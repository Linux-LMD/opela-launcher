//! opela-launcher : lanceur d'applications d'Opela (squelette).

slint::include_modules!();

use slint::ComponentHandle;

fn main() -> Result<(), slint::PlatformError> {
    tracing_subscriber::fmt()
        .with_env_filter(tracing_subscriber::EnvFilter::from_default_env())
        .init();

    let window = MainWindow::new()?;
    window.on_quit_requested(|| {
        let _ = slint::quit_event_loop();
    });
    let weak = window.as_weak();
    // Thème et accent suivent les réglages ; la minuterie doit vivre autant que la fenêtre.
    let _theme = opela::follow_settings(move |_, palette| {
        if let Some(window) = weak.upgrade() {
            opela::apply_theme!(window, Theme, palette);
        }
    });
    window.run()
}
