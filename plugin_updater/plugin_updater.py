from krita import *  # type: ignore

MENU_NAME = "PluginUpdater"
EXTENSION_ID = "pykrita_plugin_updater"
MENU_ENTRY = "Update All Plugins"


class PluginUpdater(Extension):  # type: ignore

    def __init__(self, parent):
        super().__init__(parent)

    def setup(self):
        pass

    def createActions(self, window):
        action = window.createAction(EXTENSION_ID, MENU_ENTRY)
        action.triggered.connect(self.updatePlugins)

    def updatePlugins(self):
        # code here.
        pass


app = Krita.instance()  # type: ignore
extension = PluginUpdater(parent=app)
app.addExtension(extension)
