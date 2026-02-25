// ignore: avoid_web_libraries_in_flutter
import 'dart:html' as html;

void forceWebReload() {
  html.window.navigator.serviceWorker?.getRegistrations().then((regs) {
    for (final reg in regs) {
      reg.unregister();
    }
    html.window.location.reload();
  });
}