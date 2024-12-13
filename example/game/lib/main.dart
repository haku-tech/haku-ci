import 'package:flutter/material.dart';
import 'dart:async';
import 'package:three_js/three_js.dart' as three;

void main() {
  runApp(const ExampleApp());
}

class ExampleApp extends StatefulWidget {
  const ExampleApp({super.key});

  @override
  _MyAppState createState() => _MyAppState();
}

class _MyAppState extends State<ExampleApp> {
  @override
  void initState() {
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        primarySwatch: Colors.blue,
      ),
      home: const FlutterGame(),
    );
  }
}

class FlutterGame extends StatefulWidget {
  const FlutterGame({super.key});

  @override
  _FlutterGameState createState() => _FlutterGameState();
}

class _FlutterGameState extends State<FlutterGame> {
  late three.ThreeJS threeJs;

  @override
  void initState() {
    threeJs = three.ThreeJS(
      onSetupComplete: (){setState(() {});},
      setup: setup,
    );
    super.initState();
  }
  @override
  void dispose() {
    controls.dispose();
    threeJs.dispose();
    three.loading.clear();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return threeJs.build();
  }

  late three.OrbitControls controls;

  Future<void> setup() async {
    threeJs.camera = three.PerspectiveCamera(45, threeJs.width / threeJs.height, .1, 30);
    threeJs.camera.position.setValues(3, 4, 8);

    controls = three.OrbitControls(threeJs.camera, threeJs.globalKey);
    threeJs.camera = three.PerspectiveCamera(45, threeJs.width / threeJs.height, 1, 2200);
    threeJs.camera.position.setValues(3, 6, 10);

    threeJs.scene = three.Scene();
    threeJs.scene.background = three.Color(.5,.7,.9);

    final ambientLight = three.AmbientLight(0x99ccff, 0.05);
    threeJs.scene.add(ambientLight);

    final directionalLight = three.DirectionalLight(0xffffff, 0.7);
    directionalLight.position.setValues(-10, 8, 5);
    directionalLight.castShadow = true;

    directionalLight.shadow!.mapSize.setValues(1024, 1024); // Higher resolution shadows
    directionalLight.shadow!.camera!.near = .1;
    directionalLight.shadow!.camera!.far = 30;
    directionalLight.shadow!.bias = -0.001; 

    threeJs.camera.add(directionalLight);
    threeJs.scene.add(threeJs.camera);

    threeJs.camera.lookAt(threeJs.scene.position);

    three.GLTFLoader loader = three.GLTFLoader(flipY: true).setPath('assets/');

    final ball = await loader.fromAsset( 'pokeball.glb' );
    threeJs.scene.add(ball!.scene);

    threeJs.addAnimationEvent((dt){
      controls.update();
    });
    
    threeJs.renderer?.autoClear = false; // To allow render overlay on top of sprited sphere
    threeJs.postProcessor = ([double? dt]){
      threeJs.renderer!.setViewport(0,0,threeJs.width,threeJs.height);
      threeJs.renderer!.clear();
      threeJs.renderer!.render( threeJs.scene, threeJs.camera );
      threeJs.renderer!.clearDepth();
    };
  }
}