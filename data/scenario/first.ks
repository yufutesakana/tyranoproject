;チュートリアル中 
*start
[clearfix name="act_count"]
[iscript]
TG.stat.f = {};
[endscript]
[eval exp="f.sanity_count =40"]
[eval exp="f.vision_count =0"]
[eval exp="f.life_count =0"]
[eval exp="f.self_clone_count =0"]
[eval exp="f.world_clone_count =0"]
[eval exp="f.doll_count =0"]
[eval exp="f.action_count =0"]
[eval exp="f.taisei =0"]
[eval exp="f.tyokuzenvision =0"]
[eval exp="f.talk_count=0"]
[eval exp="f.genshou =0"]
[eval exp="f.transfer_count =0"]
[eval exp="f.portal_count =0"]
[eval exp="f.fire_count =0"]
[eval exp="f.route = 0"]
[bg storage="mu.png"]
[position height=700 top=500]
このゲームは、私が書いた中二病全開の物語です最後まで書けてないのは悪しからず。[l][r]
断言しますこれはまあまあクソゲーです、ルールを説明しますね。[l][cm]
行動可能回数は、「正気度」と表示しております。[l][r]
それぞれの行動で消費される量が違います、[r]
そして行動するごとに消費する量は減っていきます。[l][cm]
正気度は初期値は40ですが、行動できる回数は30回くらいに設定出来ていると思います。[l][cm]
それでは[l][cm]
[bg storage="taitole.png"]
[position layer=message0 visible=false]
[glink text="スタート" target=*start1 x=700 y=500]
[s]
*start1
[bg storage="mu.png"]
[position layer=message0 visible=true]
ある人[r]
昔々全知全能の忘れ去られし神がいました、神はこの世界は、[r]
いいえ世界線の元になった空間を作り、息絶えたといわれています。[l][cm]
ある人[r]
今からあなたが見るは、忘れ去られし全知全能の神の終幕？[l][cm]
[cm]
[macro name="so"]
 [backlay]
 [chara_config ptext="so_text"]
 [layopt layer="0" visible="true"]
 [clearfix name="act_count"]
 [ptext size="24" x="980" y="30" layer="fix" name="act_count" text="&'【行動回数：'+f.action_count+'回】'" color="0xFFFFFF" edge="0xFF0000"]
 ソコウ／正気度：[emb exp="f.sanity_count"]
 [chara_new name="sokou" storage="chara/sokou/sokou.png" jname="ソコウ"]
 [chara_ptext name="sokou"][r]
[endmacro]

苦しいとただ何となく思った[l][r][cm]
その瞬間解放された？空間ができた。[l][cm]
分からなかった、なぜここに居るのかも、自身の名前も。[l][r]
記憶喪失というわけではなく、そもそも元から無かった様だ。[l][cm]
暇だここには何もないすることが無い。[l][cm] 

[clearfix name="act_count"]
 [ptext size="24" x="980" y="30" layer="fix" name="act_count" text="&'【行動回数：'+f.action_count+'回】'" color="0xFFFFFF" edge="0xFF0000"]
[macro name="ko"]
 [eval exp="f.action_count +=1"]
 [eval exp="f.taisei = Math.floor(f.action_count/5)"]
 [if exp="f.taisei>=f.genshou"]
 [eval exp="f.sanity_count +=0"] 
 [else]
 [eval exp="f.sanity_count -=f.genshou - f.taisei"]
 [endif]
[endmacro]
[macro name="che"]
 [if exp="f.doll_count >=1 && f.transfer_count ==1 && f.portal_count ==1 && f.fire_count ==2 && f.route ==3"]
  [jump storage=fifth.ks]
  [elsif exp="(f.doll_count >=1 && f.transfer_count ==1 && f.portal_count ==0) || (f.doll_count >=1 && f.transfer_count ==1 && f.portal_count ==1 && f.fire_count ==1)"]
   [jump storage=fourth.ks] 
   [elsif exp="f.tyokuzenvision ==5"]
    [jump storage=third.ks]
    [elsif exp="f.sanity_count <=0"]
     [jump target=*nodoing]
     [else]
      [jump target=*common]
 [endif]
[endmacro]
？？？／正気度：[emb exp="f.sanity_count"][r]
[glink text="魔法の構築" target=*magic]
[s]
*magic
[cm]
[eval exp="f.genshou=0"][ko]
[clearfix name="act_count"]
 [ptext size="24" x="980" y="30" layer="fix" name="act_count" text="&'【行動回数：'+f.action_count+'回】'" color="0xFFFFFF" edge="0xFF0000"]
？？？／正気度：[emb exp="f.sanity_count"][r]
暇で暇で限界だった、[r]
魔法を作った何かを出来るようにするために[l]
[cm]
*common
[iscript]
clearTimeout(f.hima_timer); f.hima_timer = setTimeout(function(){ TYRANO.kag.ftag.startTag("jump",{storage:"second.ks"}); },180000);
[endscript]
[glink_config auto_place="true"]
[glink text="未来視" target=*vision x=100 y=150]
[if exp="f.vision_count >=1"]
[glink text="生命創造" target=*life x=670 y=150]
[glink text="未来へ行く" target=*timetravel x=350 y=150]
[endif]
[if exp="f.life_count >=3"]
[glink text="複製" target=*clone x=100 y=250]
[endif]
[if exp="f.self_clone_count>=1"]
[glink text="複製達と話す" target=*talk x=330 y=250]
[endif]
[if exp="f.vision_count >=2 && f.life_count>=1 && (f.self_clone_count >=1 || f.world_clone_count >=4)"]
[glink text="自我を移す" target=*transfer x=670 y=250]
[endif]
[if exp="f.vision_count >=2 && f.life_count>=1 && (f.self_clone_count >=1 || f.world_clone_count >=4) && f.tyokuzenvision >=1"]
[glink text="転送陣構築" target=*portal x=360 y=350]
[elsif exp="f.portal_count>=1"]
[glink text="発動" target=*fire x=680 y=350]
[endif]
[if exp="(f.talk_count >=1 && f.self_clone_count >=1) || f.world_clone_count >=5" ]
[glink text="、、、" storage="sixth.ks" x=100 y=350]
[endif]
[s]
*vision
[iscript]
clearTimeout(f.hima_timer);
[endscript]
[cm]
[eval exp="f.genshou =1"][ko]
[if exp="f.vision_count ==0"]
？？？／正気度：[emb exp="f.sanity_count"][r]
未来を見た、暇つぶしにはよかった、だが、[r]
私は、知らなくていいものを知ってしまった。[l][cm]
[so]
人を他人を知った、良いものでもあり、苦しいものでもあったが、[r]
私はそれと、他人と、生命と、関わりたいと思い、孤独を感じた。[l]
私は未来で見た人をまね自身に名前を付けた[font size=40]ソコウ[resetfont]と。[l][cm]
[elsif exp="f.vision_count ==2"]
[so]
ある人物が話しているのを聞いた。[l][cm]
ある人[r]
この時、世界にはルールがあったと皆が知った、、、[l][cm]
[so]
未来に来ても私以外が何故いないのか知った。[l][r]
この力が邪魔をしていた、世界が受け入られず未来へ避けていたようだ。[l][cm]
[elsif exp="f.vision_count >=1"]
[so]
やはり未来は良いものだ、関われないとは言えども、他人を感じることができる。[l][cm]
[elsif exp="f.transfer_count ==0"] 
[so]
未来を見て分かった[r][cm]
[so]
ただ自我を移すだけじゃだめだ、この魔法は力は移さない、[r]
そのため未来に飛ぶため待機型魔法が必要のようだ。[l][cm]
[endif]
[eval exp="f.vision_count +=1"]
[eval exp="f.tyokuzenvision +=1"][che]
[cm]
*timetravel
[iscript]
clearTimeout(f.hima_timer);
[endscript]
[cm]
[eval exp="f.genshou =2"][ko]
[so]
あれ？何故だ未来に行けない。いや、違う。[r]
未来に来れてはいる様だ、[r][l][cm]
[so]
だが何故だ？何故生命体がいない？[r]
何もない。私しかいない。[l][cm]
[eval exp="f.tyokuzenvision =0"]
[che][cm]
*life
[iscript]
clearTimeout(f.hima_timer);
[endscript]
[cm]
[eval exp="f.genshou =5"][ko]
[eval exp="f.doll_count +=1"]
[eval exp="f.life_count +=1"]
[so][r]
[if exp="f.life_count >=3"]
何度やっても生み出せない何故？もういいこんなことなら自分に会おう。[l][cm]
[else]
生命を生み出すことはできなかった。[l][cm]
[endif]
[eval exp="f.tyokuzenvision =0"][che][cm]
*clone
[iscript]
clearTimeout(f.hima_timer);
[endscript]
[cm]
[eval exp="f.genshou =4"][ko]
[glink_config auto_place="true"]
[glink text="世界複製" target=*world_clone]
[glink text="自身を複製" target=*self_clone]
[s] 
*world_clone
[eval exp="f.tyokuzenvision =0"]
[eval exp="f.world_clone_count +=1"]
[so]
私だけでは足りないのなら、世界を増やせばいい。[r]
どこかの世界の私は、誰かに会えているだろうか。[l]
[che][cm]
*self_clone
[eval exp="f.tyokuzenvision =0"]
[eval exp="f.self_clone_count +=1"]
[so]
私を創った。これで話し相手くらいにはなるだろうか。[l]
[che][cm]
*talk 
[iscript] 
clearTimeout(f.hima_timer);
[endscript]
[eval exp="f.tyokuzenvision =0"]
[eval exp="f.talk_count +=1"]
[eval exp="f.genshou=3"][ko]
ソコウ？[r]
ああ私か、私が私を作った理由は分っているが、こんなことをしても無駄だと思うぞ？[l][r]
自身でも分かっているんだろう？こんなの一人芝居に過ぎないと。[l][cm]
[so] 、、、[l][cm]
[che][cm] 
*transfer 
[iscript] 
clearTimeout(f.hima_timer);
[endscript]
[eval exp="f.genshou =2"][ko]
[eval exp="f.tyokuzenvision =0"]
[eval exp="f.transfer_count +=1"]
[if exp="f.route == 1"]
 [eval exp="f.route = 2"] 
[endif]
[so]
私は私を置き去りにした、少し怖かったがこれでやっと。[l]
[che][cm] 
*portal
[iscript] 
clearTimeout(f.hima_timer);
[endscript]
[eval exp="f.genshou =1"][ko]
[eval exp="f.portal_count +=1"]
[eval exp="f.tyokuzenvision =0"]
[if exp="f.route == 0"]
 [eval exp="f.route = 1"]
[endif]
[so]
未来へ辿り着くための道を描く。どうか、この先に誰か居てくれ。[l]
[che][cm] 
*fire
[iscript] 
clearTimeout(f.hima_timer);
[endscript]
[eval exp="f.genshou =3"][ko]
[so]
この先には未来がある。何も無い未来かもしれない。[l][cm]
[glink_config auto_place="true"] 
[glink text="発動する" target=*doit]
[glink text="発動しない" target=*donot][s] 
*doit
[eval exp="f.fire_count +=2"]
[if exp="f.route == 2"]
 [eval exp="f.route = 3"]
[endif]
[so]
誰かに会えるのなら。私はどこへでも行こう。[l]
[che][cm] 
*donot
[eval exp="f.fire_count +=1"]
[so]
……やめよう。[r][l]
もし何も無かったら耐えられない。[l]
[che][cm]
*nodoing

ソコウ[r]
何もできず何もなせなかった。[l][cm] 
[position height=700 top=700] 
君は神をどのような未来に送りたいと考えプレイしたかい？[l][cm]
[bg storage="yarakasi.png"]
END.無二帰す[l][cm]
[jump target=*start]




















































































































































































































