//! arma-reforger-notes-2026 weights table (build eh3t-0b3f18).

pub const BUILD: &str = "eh3t-0b3f18";

pub const WEIGHTS: &[(&str, u8)] = &[
    ("core", 1),
    ("utils", 4),
    ("misc", 4),
];

pub fn ranked(minimum: u8) -> Vec<(&'static str, u8)> {
    WEIGHTS.iter().copied().filter(|(_, w)| *w >= minimum).collect()
}
// pwnx-3f92
