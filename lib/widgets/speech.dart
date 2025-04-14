import 'package:flutter/material.dart';
import 'package:hyphenatorx/languages/languageconfig.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:speech_to_text/speech_recognition_result.dart';
import 'package:speech_to_text/speech_to_text.dart';
import 'package:flutter_tts/flutter_tts.dart';
import 'package:hyphenatorx/hyphenatorx.dart';

class SpeechAnswerWidget extends StatefulWidget {
  final Image image;
  final String answer;
  final VoidCallback onComplete;

  const SpeechAnswerWidget({
    super.key,
    required this.image,
    required this.answer,
    required this.onComplete,
  });

  @override
  State<SpeechAnswerWidget> createState() => _SpeechAnswerWidgetState();
}

class _SpeechAnswerWidgetState extends State<SpeechAnswerWidget> {
  final SpeechToText _speechToText = SpeechToText();
  final FlutterTts _flutterTts = FlutterTts();
  bool _speechEnabled = false;
  bool isDone = false;
  bool _permissionGranted = false;
  bool _isTtsPlaying = false;
  String _lastWords = '';
  String _hyphenatedText = '';

  late Hyphenator hyphenator;

  @override
  void initState() {
    super.initState();
    _checkPermission();
    _initializeHyphenator();
    _flutterTts.setCompletionHandler(() {
      setState(() {
        _isTtsPlaying = false;
      });
    });
  }

  Future<void> _initializeHyphenator() async {
    hyphenator = Hyphenator(await LanguageConfig.load(Language.language_en_us));
  }

  Future<void> _checkPermission() async {
    var status = await Permission.microphone.status;
    if (!status.isGranted) {
      status = await Permission.microphone.request();
    }

    if (status.isGranted) {
      _initSpeech();
    } else {
      setState(() {
        _permissionGranted = false;
      });
    }
  }

  void _initSpeech() async {
    _speechEnabled = await _speechToText.initialize();
    setState(() {
      _permissionGranted = true;
    });
  }

  void _startListening() async {
    if (_permissionGranted && !_isTtsPlaying) {
      await _speechToText.listen(onResult: _onSpeechResult);
      setState(() {});
    }
  }

  void _stopListening() async {
    await _speechToText.stop();
    setState(() {});
  }

  void _onSpeechResult(SpeechRecognitionResult result) {
    setState(() {
      _lastWords = result.recognizedWords;
    });

    if (_lastWords.trim().toLowerCase() == widget.answer.trim().toLowerCase() &&
        !isDone) {
      isDone = true;
      Future.delayed(const Duration(seconds: 1), () {
        widget.onComplete();
      });
    }
  }

  Future<void> _setTtsVoice() async {
    await _flutterTts.setVoice({
      "name": "en-us-x-sfg#male_1-local",
      "locale": "en-US",
    });
  }

  Future<void> _speakWithSyllables() async {
    setState(() {
      _isTtsPlaying = true;
    });

    // await _flutterTts.setSpeechRate(0.3);
    // await _flutterTts.setPitch(1.0);
    // await _flutterTts.setVolume(1.0);
    await _setTtsVoice();

    List<String> syllables = hyphenator.syllablesWord(widget.answer);
    setState(() {
      _hyphenatedText = syllables.join('-');
    });

    for (String syllable in syllables) {
      await _flutterTts.speak(syllable);
      await Future.delayed(const Duration(milliseconds: 700));
    }

    setState(() {
      _isTtsPlaying = false;
    });
  }

  Future<void> _speakFullWord() async {
    setState(() {
      _isTtsPlaying = true;
    });

    await _flutterTts.setSpeechRate(0.5);
    await _flutterTts.setPitch(1.0);
    await _flutterTts.setVolume(1.0);
    await _setTtsVoice();

    await _flutterTts.speak(widget.answer);

    setState(() {
      _isTtsPlaying = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        widget.image,
        const SizedBox(height: 16),

        // Full word with speaker button
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              widget.answer,
              style: Theme.of(context).textTheme.headlineSmall,
            ),
            IconButton.outlined(
              icon: const Icon(Icons.volume_up),
              onPressed:
                  _isTtsPlaying || _speechToText.isListening
                      ? null
                      : _speakFullWord,
            ),
          ],
        ),

        const SizedBox(height: 10),

        // Hyphenated word with speaker button
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              _hyphenatedText.isEmpty
                  ? "Tap to split into syllables"
                  : _hyphenatedText,
              style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.bold,
                color: Colors.blue,
              ),
            ),
            IconButton.outlined(
              icon: const Icon(Icons.volume_up),
              onPressed:
                  _isTtsPlaying || _speechToText.isListening
                      ? null
                      : _speakWithSyllables,
            ),
          ],
        ),

        const SizedBox(height: 16),

        Text(
          _lastWords,
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
            fontWeight: FontWeight.bold,
            color: isDone ? Colors.green : Colors.red,
          ),
        ),

        const SizedBox(height: 16),

        ElevatedButton.icon(
          label: Text(
            _speechToText.isListening
                ? "Stop speaking"
                : _speechEnabled
                ? "Tap to speak"
                : "Speech not available",
          ),
          onPressed:
              _permissionGranted && !_isTtsPlaying
                  ? (_speechToText.isNotListening
                      ? _startListening
                      : _stopListening)
                  : null,
          icon: Icon(_speechToText.isNotListening ? Icons.mic : Icons.mic_off),
        ),
      ],
    );
  }
}
