# This Python file uses the following encoding: utf-8
import sys

from PySide6.QtWidgets import QApplication

from widget import TranslatorWidget


def main() -> None:
    """Launch the GUI translator."""
    app = QApplication([])
    window = TranslatorWidget()
    window.resize(640, 200)
    window.show()
    sys.exit(app.exec())


if __name__ == "__main__":
    main()
