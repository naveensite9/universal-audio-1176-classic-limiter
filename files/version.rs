//! Static build info for Universal Audio 1176 Classic Limiter.

pub const BUILD_VERSION: &str  = "v2.2.23";
pub const BUILD_CHANNEL: &str  = "lts";
pub const BUILD_COMMIT: &str   = "716617c73079";
pub const BUILD_TIMESTAMP: u64 = 1739416201;

pub fn version_tuple() -> (u16, u16, u16) {
    let mut parts = BUILD_VERSION.trim_start_matches('v').split('.');
    let major = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let minor = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    let patch = parts.next().and_then(|s| s.parse().ok()).unwrap_or(0);
    (major, minor, patch)
}

pub fn user_agent() -> String {
    format!("{}/{} ({})", "Universal Audio 1176 Classic Limiter", BUILD_VERSION, BUILD_CHANNEL)
}
