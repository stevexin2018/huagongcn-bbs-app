"""Apply after flutter create --platforms=android . ; idempotent."""
from pathlib import Path
root=Path(__file__).resolve().parents[1]/'android'
def change(file,old,new):
    text=file.read_text(encoding='utf-8')
    if new in text:return
    if old not in text:raise RuntimeError(f'Unexpected Android template: {file.name}')
    file.write_text(text.replace(old,new,1),encoding='utf-8')
change(root/'settings.gradle','version "7.3.0"','version "7.4.2"')
change(root/'settings.gradle','version "1.7.10"','version "1.8.22"')
change(root/'app/build.gradle','applicationId "com.example.huagongcn_bbs_app"','applicationId "com.huagongjxcn.bbs"')
m=root/'app/src/main/AndroidManifest.xml'
change(m,'android:name=".MainActivity"','android:name="com.example.huagongcn_bbs_app.MainActivity"')
change(m,'android:label="huagongcn_bbs_app"','android:label="化工论坛"')
if 'android.permission.INTERNET' not in m.read_text(encoding='utf-8'):
    change(m,'    <application','    <uses-permission android:name="android.permission.INTERNET"/>\n    <uses-permission android:name="android.permission.ACCESS_NETWORK_STATE"/>\n    <application')
