
import 'dart:io';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:googleapis/drive/v3.dart' as drive;
import 'package:googleapis_auth/googleapis_auth.dart';

class GoogleDriveService {

  static final _googleSignIn = GoogleSignIn.standard(
    scopes: [drive.DriveApi.driveFileScope],
  );

  static Future uploadFile(File file) async {
    final account = await _googleSignIn.signIn();
    if(account==null) throw Exception("Sign in failed");

    final headers = await account.authHeaders;
    final client = GoogleAuthClient(headers);
    final driveApi = drive.DriveApi(client);

    final media = drive.Media(file.openRead(), file.lengthSync());
    final driveFile = drive.File()..name = file.path.split("/").last;

    await driveApi.files.create(driveFile, uploadMedia: media);
  }
}

class GoogleAuthClient extends BaseClient {
  final Map<String,String> _headers;
  GoogleAuthClient(this._headers);

  @override
  Future<StreamedResponse> send(BaseRequest request) {
    request.headers.addAll(_headers);
    return request.send();
  }
}
