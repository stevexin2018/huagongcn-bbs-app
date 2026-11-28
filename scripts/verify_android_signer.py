"""Verify APK signing identity. Never reads or copies private keys."""
import os,re,shutil,subprocess,sys
from pathlib import Path
def verify(apk):
    sdk=Path(os.environ['ANDROID_HOME'])
    jars=sorted((sdk/'build-tools').glob('*/lib/apksigner.jar'),key=lambda x:tuple(int(n) for n in re.findall(r'\d+',x.parents[1].name)),reverse=True)
    if not jars:raise SystemExit('Missing Android SDK apksigner')
    jhome=os.environ.get('JAVA_HOME')
    java=str(Path(jhome)/'bin'/('java.exe' if os.name=='nt' else 'java')) if jhome else shutil.which('java')
    raw=subprocess.check_output([java,'-jar',str(jars[0]),'verify','--print-certs',str(apk)],text=True)
    found=re.findall(r'Signer #\d+ certificate SHA-256 digest: ([0-9a-fA-F]+)',raw)
    expected=(Path(__file__).resolve().parent/'android-signing-sha256.txt').read_text(encoding='ascii').strip().lower()
    if [x.lower() for x in found]!=[expected]:raise SystemExit('Different signing identity. This APK cannot update the distributed build; do not publish as an upgrade.')
    print('APK signing identity verified.')
if __name__=='__main__':verify(Path(sys.argv[1]))
