import 'package:flutter/cupertino.dart';
import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/flutter_svg.dart';
bool jilhaparishadVoted = false;
bool panchayatVoted = false;
class VotingScreen extends StatefulWidget {
  const VotingScreen({super.key});

  @override
  State<VotingScreen> createState() => _VotingScreenState();
}

class _VotingScreenState extends State<VotingScreen> {
  final AudioPlayer _player = AudioPlayer();
  bool _dialogShown = false;

  @override
  void initState() {
    super.initState(); // ✅ MUST be first

    WidgetsBinding.instance.addPostFrameCallback((_) async {
      // if (!mounted || _dialogShown) return;
      // _dialogShown = true;

      // await playAudio(); // 🔊 play audio first

      showDialog(
        context: context,
        barrierDismissible: false,
        builder: (_) =>  EVMDemoDialog(),
      );
    });
  }

  @override
  void dispose() {
    _player.dispose(); // ✅ VERY IMPORTANT
    super.dispose();
  }
  Future<void> playAudio() async {
    await _player.stop(); // safety
    await _player.play(AssetSource('audio/voice1.mp3'));
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF2F2F2),
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(20.0),
            child: Column(
              children: [
                _header(),
                _redBanner(),
                const SizedBox(height: 12),
                const Text(
                  'मशीन 1',
                  style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
                ),
                const SizedBox(height: 12),

                _sectionTitle('जिल्हा परिषद पदासाठी मतदान करा'),
                _tableHeader(),
                _candidateRow(
                  index: 1,
                  name: 'सौ. संगीता राधेश मोरे',
                  imageUrl:
                      'assets/png/candidatePhoto.jpg', // replace with real image
                  showVoteText: true,
                  selectedVote:'jilhaParishad',
                  selectedFlag: jilhaparishadVoted,
                ),
                _emptyRow(),
                _emptyRow(),

                const SizedBox(height: 16),
                _sectionTitle(
                  'पंचायत समिती पदासाठी मतदान करा',
                  bgColor: const Color(0xFFFFE6E6),
                ),
                _tableHeader(bgColor: const Color(0xFFFFE6E6)),
                _candidateRow(
                  index: 1,
                  name: 'श्री. सूर्यकांत आनंद पाटील',
                  imageUrl: 'assets/png/candidatePhoto.jpg',
                  showVoteText: true,
                  selectedVote:'panchayat',
                  selectedFlag: panchayatVoted,
                  bgColor: const Color(0xFFFFE6E6),
                ),
                _emptyRow(bgColor: const Color(0xFFFFE6E6)),
              ],
            ),
          ),
        ),
      ),
    );
  }

  DemoVotingDoneDialog(){
    return Dialog(
      backgroundColor: Colors.transparent,
      child: Container(
        width: 380,
        padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 28),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Green Check Icon
            Container(
              width: 70,
              height: 70,
              decoration: const BoxDecoration(
                color: Colors.green,
                shape: BoxShape.circle,
              ),
              child: const Icon(
                Icons.check,
                color: Colors.white,
                size: 40,
              ),
            ),

            const SizedBox(height: 20),

            /// Marathi Title
            const Text(
              'डेमो मतदान पूर्ण झाले!',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontSize: 20,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 6),

            /// English Subtitle
            const Text(
              'Demo Voting Done',
              style: TextStyle(
                fontSize: 15,
                fontWeight: FontWeight.w500,
              ),
            ),

            const SizedBox(height: 10),

            /// Description
            const Text(
              'सर्व मते यशस्वीरित्या दिली गेली आहेत',
              textAlign: TextAlign.center,
              style: TextStyle(fontSize: 14),
            ),

            const SizedBox(height: 22),

            /// Confirm Button
            SizedBox(
              width: 140,
              height: 44,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.check, size: 18),
                label: const Text(
                  'ठीक आहे',
                  style: TextStyle(fontSize: 15),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  // playAudio();
                  WidgetsBinding.instance.addPostFrameCallback((_) {
                    showDialog(
                      context: context,
                      barrierDismissible: false,
                      builder: (_) =>  EVMDemoDialog(),
                    );
                  });
                },
              ),
            ),
          ],
        ),
      ),
    );
  }

  EVMDemoDialog(){
    return Dialog(
      backgroundColor: Colors.black26,
      child: Container(
        width: 420,
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.green, width: 2),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            /// Top Icon
            Container(
              padding: const EdgeInsets.all(12),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: Color(0xFFE8F5E9),
              ),
              child: const Icon(Icons.verified, color: Colors.green, size: 40),
            ),

            const SizedBox(height: 12),

            /// Title
            const Text(
              'EVM डेमो मशीन',
              style: TextStyle(
                fontSize: 22,
                fontWeight: FontWeight.bold,
                color: Colors.green,
              ),
            ),

            const SizedBox(height: 16),

            /// Content Box
            Container(
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF1F8FF),
                borderRadius: BorderRadius.circular(12),
                border: Border.all(color: Colors.green),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text(
                    'जिल्हा परिषद आणि पंचायत समिती निवडणूक',
                    style: TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.bold,
                      color: Colors.green,
                    ),
                  ),
                  SizedBox(height: 6),
                  Text('निवडणूक: सराव', style: TextStyle(fontSize: 14)),
                  SizedBox(height: 12),

                  /// Steps
                  Text(
                    '🗳️ मतदान प्रक्रिया:',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  SizedBox(height: 8),

                  _StepItem(text: '1. जिल्हा परिषद (ZP) पदासाठी मत द्या'),
                  _StepItem(text: '2. पंचायत समिती पदासाठी मत द्या'),

                  SizedBox(height: 10),

                  /// Warning
                  Text(
                    '⚠️ सूचना: एका मतदाराला दोन्ही पदांसाठी मत देणे आवश्यक आहे.',
                    style: TextStyle(
                      fontSize: 13,
                      color: Colors.red,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 20),

            /// Start Button
            SizedBox(
              width: double.infinity,
              height: 48,
              child: ElevatedButton.icon(
                icon: const Icon(Icons.play_arrow),
                label: const Text(
                  'डेमो सुरू करा',
                  style: TextStyle(fontSize: 16),
                ),
                style: ElevatedButton.styleFrom(
                  backgroundColor: Colors.green,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
                onPressed: () {
                  Navigator.pop(context);
                  playAudio();
                  setState(() {
                    jilhaparishadVoted =false;
                    panchayatVoted =false;
                  });
                },
              ),
            ),

            const SizedBox(height: 12),

            /// Error Message
            Container(
              padding: const EdgeInsets.all(10),
              decoration: BoxDecoration(
                color: const Color(0xFFFFEBEE),
                borderRadius: BorderRadius.circular(8),
                border: Border.all(color: Colors.red),
              ),
              child: const Row(
                children: [
                  Icon(Icons.warning, color: Colors.red, size: 18),
                  SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      'हे फक्त डेमो आहे. खरी मतदान यंत्र नाही.',
                      style: TextStyle(color: Colors.red, fontSize: 13),
                    ),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
  // ---------------- Widgets ----------------
  Widget _header() {
    return Column(
      children: const [
        SizedBox(height: 8),
        Text('निवडणुकीचे नाव *', style: TextStyle(fontWeight: FontWeight.bold)),
        SizedBox(height: 4),
        Text(
          'सरखडे - जिल्हा परिषद आणि सरखडे - पंचायत समिती\nडमी मतदान यंत्र',
          textAlign: TextAlign.center,
        ),
        SizedBox(height: 12),
      ],
    );
  }

  Widget _redBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(12),
      color: Colors.red,
      child: const Text(
        'जिल्हा परिषद आणि पंचायत समिती पदासाठी मतदान करा',
        textAlign: TextAlign.center,
        style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _sectionTitle(String text, {Color bgColor = Colors.white}) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(8),
      color: bgColor,
      child: Text(
        text,
        textAlign: TextAlign.center,
        style: const TextStyle(fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _tableHeader({Color bgColor = Colors.white}) {
    return Container(
      color: bgColor,
      child: Row(
        children: const [
          _Cell(text: 'अ.क्र.', flex: 1, bold: true),
          _Cell(text: 'उमेदवाराचे नाव', flex: 3, bold: true),
          _Cell(text: 'फोटो', flex: 1, bold: true),
          _Cell(text: 'चिन्ह', flex: 1, bold: true),
          _Cell(text: 'बाण', flex: 1, bold: true),
          _Cell(text: 'बटन', flex: 2, bold: true),
        ],
      ),
    );
  }

  Widget _candidateRow({
    required int index,
    required String name,
    required String selectedVote,
    required String imageUrl,
    required bool selectedFlag,
    bool showVoteText = false,
    Color bgColor = Colors.white,
  }) {
    return Container(
      color: bgColor,
      child: Row(
        children: [
          _Cell(text: index.toString(), flex: 1),
          _Cell(text: name, flex: 3),
          _Cell(flex: 1, child: Image.asset(imageUrl, height: 50)),
          _Cell(flex: 1, child: const Icon(Icons.front_hand)),
          _Cell(
            flex: 1,
            child:selectedFlag ? Image.asset(
              'assets/png/red-arrow-left-pointing-5.png',
              color: Colors.red,
            ) : SvgPicture.asset('assets/svg/Left_Arrow.svg'),
          ),
          _Cell(
            flex: 2,
            child: Opacity(
              opacity: selectedFlag ? 0.5:1,
              child: Padding(
                padding: const EdgeInsets.all(10.0),
                child: Center(
                  child: ElevatedButton(
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.indigo,
                      shape: const StadiumBorder(),
                    ),
                    onPressed: () {
                      bool shouldShowDialog = false;
                      setState(() {
                        if (selectedVote == 'jilhaParishad') {
                          jilhaparishadVoted = true;
                          if (panchayatVoted) {
                            shouldShowDialog = true;
                          }
                        } else {
                          panchayatVoted = true;
                          if (jilhaparishadVoted) {
                            shouldShowDialog = true;
                          }
                        }
                      });
                      if (shouldShowDialog) {
                        WidgetsBinding.instance.addPostFrameCallback((_) {
                          if (!mounted) return;

                          showDialog(
                            context: context,
                            barrierDismissible: false,
                            builder: (_) =>  DemoVotingDoneDialog(),
                          );
                        });
                      }

                    },
                    child: Text(
                      showVoteText ? 'बटन दाबा' : '',
                      style: TextStyle(fontSize: 15, color: Colors.white),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyRow({Color bgColor = Colors.white}) {
    return Container(
      color: bgColor,
      child: Row(
        children: const [
          _Cell(text: '', flex: 1),
          _Cell(text: '', flex: 3),
          _Cell(text: '', flex: 1),
          _Cell(text: '', flex: 1),
          _Cell(text: '', flex: 1),
          _Cell(text: '', flex: 2),
        ],
      ),
    );
  }
}

// ---------------- Reusable Cell ----------------

class _Cell extends StatelessWidget {
  final String? text;
  final Widget? child;
  final int flex;
  final int? height;
  final bool bold;

  const _Cell({
    this.text,
    this.child,
    required this.flex,
    this.height,
    this.bold = false,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      flex: flex,
      child: Container(
        height: (height ?? 60).toDouble(),
        alignment: Alignment.center,
        decoration: BoxDecoration(border: Border.all(color: Colors.black)),
        child:
            child ??
            Text(
              text ?? '',
              textAlign: TextAlign.center,
              style: TextStyle(
                fontWeight: bold ? FontWeight.bold : FontWeight.normal,
                fontSize: 20,
              ),
            ),
      ),
    );
  }
}







/// Step Item Widget
class _StepItem extends StatelessWidget {
  final String text;
  const _StepItem({required this.text});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 6),
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(8),
        border: Border.all(color: Colors.green),
      ),
      child: Text(text),
    );
  }
}




