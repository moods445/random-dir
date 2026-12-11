use std::fs;
use std::time::{SystemTime, UNIX_EPOCH};

/// 内置版本号。
const VERSION: &str = "v1.02";

/// C 标准库 `struct tm` 中 POSIX 规定的 9 个 `int` 字段。
#[repr(C)]
struct Tm {
    tm_sec: i32,
    tm_min: i32,
    tm_hour: i32,
    tm_mday: i32,
    tm_mon: i32,  // 0-11
    tm_year: i32, // 距离 1900 年的年数
    tm_wday: i32,
    tm_yday: i32,
    tm_isdst: i32,
}

#[cfg(not(windows))]
extern "C" {
    fn localtime_r(time: *const i64, result: *mut Tm) -> *mut Tm;
}

#[cfg(windows)]
extern "C" {
    // MSVC 的 `localtime_s` 是内联函数，真正导出的符号是 `_localtime64_s`。
    fn _localtime64_s(result: *mut Tm, time: *const i64) -> i32;
}

/// 把 Unix 时间戳（秒）转换为本地时间。
fn local_time(secs: i64) -> Option<Tm> {
    let mut tm = Tm {
        tm_sec: 0,
        tm_min: 0,
        tm_hour: 0,
        tm_mday: 0,
        tm_mon: 0,
        tm_year: 0,
        tm_wday: 0,
        tm_yday: 0,
        tm_isdst: 0,
    };

    // SAFETY: 传入的指针均指向有效的、存活时间覆盖整个调用的栈上数据，
    // `Tm` 的前 9 个字段布局与 C 的 `struct tm` 一致。
    unsafe {
        #[cfg(not(windows))]
        {
            if localtime_r(&secs, &mut tm).is_null() {
                return None;
            }
        }
        #[cfg(windows)]
        {
            if _localtime64_s(&mut tm, &secs) != 0 {
                return None;
            }
        }
    }

    Some(tm)
}

fn main() -> std::io::Result<()> {
    // `random-dir --version` / `-V` 只打印版本号，不创建目录。
    if let Some(arg) = std::env::args().nth(1) {
        if arg == "--version" || arg == "-V" {
            println!("random-dir {VERSION}");
            return Ok(());
        }
    }

    let secs = SystemTime::now()
        .duration_since(UNIX_EPOCH)
        .expect("系统时间早于 Unix 纪元")
        .as_secs() as i64;

    let tm = local_time(secs).expect("无法转换本地时间");

    let name = format!(
        "rd-{:04}{:02}{:02}-{:02}{:02}{:02}",
        tm.tm_year + 1900,
        tm.tm_mon + 1,
        tm.tm_mday,
        tm.tm_hour,
        tm.tm_min,
        tm.tm_sec
    );

    fs::create_dir_all(&name)?;
    println!("已创建文件夹: {name}");

    Ok(())
}
