class HalloweenSkull : Actor {
	bool jawless;
	Default {
		+DECOUPLEDANIMATIONS;
		//$Arg0 Eyes
		//$Arg0Tooltip Whether the skull will have eyes
		//$Arg1 Animate
		//$Arg1Tooltip Whether the skull will play idle animations
		//$Arg2 Candle
		//$Arg2Tooltip Whether the skull has a candle
		
		//$Category themistercat
		
		Radius 4;
		Height 12;
	}
	
	override void PostBeginPlay() {
		super.PostBeginPlay();
		if(!jawless) {
			string modelName = random(0,1) == 0 ? "models/themistercat/skull/skull.iqm" : "models/themistercat/skull/skull_2.iqm";
			A_ChangeModel(modeldef:"", model:modelName, animation:"models/themistercat/skull/skull.iqm");
		}
		if(args[0] == 0) {
			SetNamedBoneScaling("eyes", (0,0,0), SB_REPLACE, 0);
		}
		if(args[2] == 0) {
			SetNamedBoneScaling("candle", (0,0,0), SB_REPLACE, 0);
			A_ChangeModel(modeldef:"", skinindex: 0, skin:"models/themistercat/skull/skull_diffuse.png", flags: CMDL_USESURFACESKIN);
		}
		else {
			SetNamedBoneTranslation("candle", (0, random(-4, 0), 0));
			A_AttachLightDef("CandleLight", "LIGHT_SKULLCANDLE");
		}
	}
	
	States {
		Spawn:
		SKLL A 1 NoDelay SetAnimation("Default");
		SpawnLoop:
		SKLL A random(250, 350) { if(args[1] > 0) { SetAnimation(String.Format("Idle%d", random(1, 4)), framerate: random(12, 24)); } }
		loop;
	}
	
}

class HalloweenSkull_NoJaw : HalloweenSkull {
	override void PostBeginPlay() {
		string modelName = random(0,1) == 0 ? "models/themistercat/skull/skull_jawless.iqm" : "models/themistercat/skull/skull_jawless_2.iqm";
		A_ChangeModel(modeldef:"", model:modelName);
		jawless = true;
		super.PostBeginPlay();
	}
}
