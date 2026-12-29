package funkin.storage;

import android.Manifest;
import android.app.Activity;
import android.content.Intent;
import android.content.pm.PackageManager;
import android.net.Uri;
import android.os.Build;
import android.os.Environment;
import android.provider.Settings;
import android.widget.Toast;
import org.haxe.extension.Extension;

public class StorageAccess {
	public static boolean hasAccess() {
		if (Build.VERSION.SDK_INT >= 30)
			return Environment.isExternalStorageManager();
		if (Build.VERSION.SDK_INT >= 23)
			return Extension.mainActivity.checkSelfPermission(Manifest.permission.WRITE_EXTERNAL_STORAGE) == PackageManager.PERMISSION_GRANTED;
		return true;
	}

	public static String getPath() {
		return Environment.getExternalStorageDirectory().getAbsolutePath() + "/.codename/";
	}

	public static void request() {
		final Activity activity = Extension.mainActivity;
		activity.runOnUiThread(new Runnable() {
			public void run() {
				Toast.makeText(activity, "Разрешите доступ к файлам и перезапустите игру", Toast.LENGTH_LONG).show();
				if (Build.VERSION.SDK_INT >= 30) {
					try {
						activity.startActivity(new Intent(Settings.ACTION_MANAGE_APP_ALL_FILES_ACCESS_PERMISSION,
							Uri.parse("package:" + activity.getPackageName())));
					} catch (Exception e) {
						activity.startActivity(new Intent(Settings.ACTION_MANAGE_ALL_FILES_ACCESS_PERMISSION));
					}
				} else if (Build.VERSION.SDK_INT >= 23) {
					activity.requestPermissions(new String[] { Manifest.permission.WRITE_EXTERNAL_STORAGE }, 1001);
				}
			}
		});
	}
}
