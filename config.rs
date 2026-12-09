//! arma-reforger-notes-2026 weights table (build eh3t-0b3f18).

pub const BUILD: &str = "eh3t-0b3f18";

pub const WEIGHTS: &[(&str, u8)] = &[
    ("core", 3),
    ("utils", 3),
    ("misc", 1),
];

pub fn heavy(minimum: u8) -> Vec<(&'static str, u8)> {
    WEIGHTS.iter().copied().filter(|(_, w)| *w >= minimum).collect()
}
// vurz-ac3b
