// Collection Steam « Mods au francais embarque » (Inventaire\Francais_embarque.csv) : 157 objets attendus, generes le 2026-12-30.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3547048994", "[KV] Impassable Map Maker (Continued)"],
  ["2044003955", "[PS] Reconditioning Pod (Continued)"],
  ["2013940581", "[RF] Rumor Has It.... (Continued)"],
  ["2019014307", "[sd] Luciferium Production (Continued)"],
  ["3277375546", "[SR]Realistic Ore Generation (Continued)"],
  ["3253521389", "[SYR] Harvest Yield (Continued)"],
  ["3253596705", "[SYR] Individuality (Continued)"],
  ["3345223519", "[SYR] Metallic Batteries (Continued)"],
  ["3361231919", "[SYR] More Slaves (Continued)"],
  ["3762723122", "[WG] RimPacts - Diplomacy Overhaul"],
  ["2270039395", "[XND] Memorable Auroras (Continued)"],
  ["2269697598", "[XND] Profitable Weapons (Continued)"],
  ["730936602", "Achtung!"],
  ["3806101377", "Adaptive Storage Neolithic Renew"],
  ["2800155563", "All Memories Fade"],
  ["3515165298", "Almost There! Fork"],
  ["3574400467", "Ambient Light"],
  ["3667046888", "Animals Forage (Continued)"],
  ["2567847051", "Apex: Rimworld Legends (Continued)"],
  ["2195469123", "Apothecary (Continued)"],
  ["2900667470", "Auto Tamer (Continued)"],
  ["3402821177", "Auto-Name Animals (Continued)"],
  ["2470434195", "Bad Leather Category"],
  ["2470221991", "Bad Meat Category"],
  ["2195986094", "Best Mix (Continued)"],
  ["3006899215", "Better Beggars (Continued)"],
  ["3307031939", "BioReactor (Continued)"],
  ["3540117812", "Biosculpter Detox"],
  ["3272451634", "BioSculptingPlus (Continued)"],
  ["3654799710", "Birth Quality Lifespan Fix"],
  ["2359846788", "BoomMod Expanded"],
  ["3643170015", "Butter++"],
  ["867467808", "Camera+"],
  ["3810118914", "Cargo Fuel \u0026 Reserve"],
  ["2827497888", "Cats Hunt For Fun"],
  ["2007268173", "Centralized Climate Control (Continued)"],
  ["3838917129", "Chemfuel Appliances Expanded (Continued)"],
  ["3836765380", "Cherokee Sling - Vehicle and Container Airlift"],
  ["2582875043", "Choose Biome Commonality"],
  ["2564042934", "Choose Wild Animal Spawns"],
  ["2564446762", "Choose Wild Plant Spawns"],
  ["3549864494", "Chrono Save"],
  ["2275655161", "Clothing Sorter"],
  ["2314304057", "Combat Readiness Check (Continued)"],
  ["3195912079", "Continue Button"],
  ["3018130534", "Crop Rotation"],
  ["3466196477", "Crypto-Tech : Craftable"],
  ["2841231775", "Custom Prisoner Interactions"],
  ["2010863958", "Directly Abandon Settlement"],
  ["3659005144", "Disease Immunity Progress Tracker"],
  ["3607724833", "Dress for the Weather (Continued)"],
  ["2195390245", "Drug Policy Fix (Continued)"],
  ["1662119905", "Dubs Mint Minimap"],
  ["3855776557", "Dungeon Pack (Continued)"],
  ["3768510883", "Empire Progressive Buildings"],
  ["2194481462", "Emporium (Continued)"],
  ["2026595894", "Expanded Roofing (Continued)"],
  ["2937876372", "Export and Import Mod Settings"],
  ["2197425463", "Fire Warden (Continued)"],
  ["3546441029", "Fuel Economy (Continued)"],
  ["3523734445", "Go the Fork to Sleep"],
  ["2898826891", "Harvest When Butchering"],
  ["2799728059", "Haul Mined Chunks"],
  ["3844425399", "Hemophage Warcasket"],
  ["3783522506", "Hospitality - Invite to Stay"],
  ["3711584147", "HostageTaker"],
  ["3844416912", "Hunterphage Xenotype (Continued)"],
  ["2023661266", "I Clearly Have Enough! (Continued)"],
  ["3317403790", "Ice Is Slippery"],
  ["3647833135", "Interaction-Area Settings"],
  ["2052271495", "Ivory and Jade Carving (Continued)"],
  ["2070686241", "Legacy Ark (Continued)"],
  ["2739581441", "Linkable Settings"],
  ["2659985388", "Live With The Pain"],
  ["3798782281", "Local Mineral Scanner"],
  ["2800857642", "Map Preview"],
  ["2889861094", "Matrix Rimloaded (Continued)"],
  ["2153065191", "MedPod"],
  ["2379076640", "More Faction Interaction (Continued)"],
  ["2786832432", "More Thrumbos (Continued)"],
  ["3757516418", "Most Skilled Bill Restriction"],
  ["3235960401", "Move Interaction Cell"],
  ["2909126210", "New Game Plus"],
  ["2439159828", "New Limbs Needs Training"],
  ["3859914593", "No More F*cking Tabs!"],
  ["2390808201", "Outer Rim - Tatooine Sandcrawler (Continued)"],
  ["3841078351", "Overlord Warcasket"],
  ["3656819555", "Party Your F****** Ass Off (Continued)"],
  ["3583129312", "Pass It Through The Window! (Continued)"],
  ["3548290568", "Pawn Name Variety (Continued)"],
  ["2014789938", "Pawn Target Fix"],
  ["3766728761", "Persona Weapons Unbound"],
  ["3346955193", "Perspective: Buildings (Continued)"],
  ["3774922633", "Pick Up And Haul - Shared Storage Access"],
  ["3781161160", "Plants Are Fun"],
  ["2018276375", "Plasteel Surgery (Continued)"],
  ["3862601831", "Plush Toys!"],
  ["717632155", "PowerSwitch"],
  ["3854587272", "Predictable Weather"],
  ["2898000489", "Prison Commons (Continued)"],
  ["3654068121", "Prisoners Can Betray"],
  ["2595360307", "Prisoners Dont Have Keys"],
  ["2602436826", "Prisoners Should Fear Turrets"],
  ["2030354690", "Pulsefire Turret (Continued)"],
  ["2572086023", "Quality And Durability (Continued)"],
  ["2850854272", "Questionable Ethics Enhanced (Continued)"],
  ["3271115410", "Rails and Roads of the Rim (Continued)"],
  ["2496563418", "Rats!"],
  ["3762441264", "Readable Numbers"],
  ["3829689122", "Realistic Human Sounds (Continued)"],
  ["3835737267", "Realistic Rain"],
  ["2904906618", "Recipe icons (Continued)"],
  ["2567364887", "Reclaim, Reuse, Recycle (Continued)"],
  ["3253550009", "Recycle This (Continued)"],
  ["3853558632", "Reinforced Mechanoid 2 (Continued)"],
  ["2692669482", "Relevant Stats In Description"],
  ["2040207011", "Remove All Bodyparts (Continued)"],
  ["3743710674", "RimJoust"],
  ["3817820660", "RimMarket"],
  ["2263331727", "RimQuest (Continued)"],
  ["2562018758", "Rimworld: Spartan Foundry (Continued)"],
  ["2280318231", "Roads of the Rim (Continued)"],
  ["2846919540", "Royal Thrumbos (Continued)"],
  ["2022480344", "Run and Hide (Continued)"],
  ["3814428597", "Shipcracker Warcasket"],
  ["2475965842", "Show Me Your Hands"],
  ["3218690663", "Show Mod Updates"],
  ["3338920230", "Show Possible Materials"],
  ["3538863870", "Simple Improve"],
  ["3261302741", "Smarter Deconstruction and Mining (Continued)"],
  ["3012491521", "Smarter Visitors"],
  ["3380299912", "Snow Covers All"],
  ["2503519676", "Some Like It Rotten"],
  ["2940072380", "Some Things Float"],
  ["2024346916", "Spartan Foundry Warcraft (Continued)"],
  ["3071298014", "Stack gap"],
  ["826366050", "Stack XXL"],
  ["2798767227", "Stuff List (Continued)"],
  ["2559826227", "Suppression (Continued)"],
  ["2138635288", "Tab-sorting"],
  ["3311902091", "Tending Takes Time"],
  ["3546354153", "The Price Is Right (Continued)"],
  ["2007359174", "The Witcher Trials (Continued)"],
  ["3821100591", "Toxin Warcasket"],
  ["2228219259", "Turn It On and Off - RePowered"],
  ["2921021769", "TV is Educational"],
  ["2937778775", "Ultratech Shades (Continued)"],
  ["3776637622", "Unique Melee Weapons"],
  ["3707263149", "Unique Weapons Unbound"],
  ["3396308787", "Use This Instead"],
  ["2900645347", "Vanilla Outposts Expanded Expanded: Ranch (Continued)"],
  ["2014616487", "Various Space Ship Chunk (Continued)"],
  ["3570531169", "Visual XML Patches"],
  ["2290406586", "Weapons Sorter"],
  ["3794698080", "Xenogerm Trader Stock"],
  ["3745434121", "Yet Another Research Tree (YART)"],
  ["928376710", "Zombieland"]
  ];
  if (!/\/sharedfiles\/managecollection\//.test(location.pathname) || typeof AddSpecifiedChildToCollection !== 'function') {
    console.error('Ouvrir la page « Modifier la collection » (managecollection) en tant que proprietaire.');
    return;
  }
  const sleep = ms => new Promise(r => setTimeout(r, ms));
  const want = new Map(EXPECTED);
  const current = () => new Map([...document.querySelectorAll('#sortable_items [id^=sharedfile_], #sortable_child_collections [id^=sharedfile_]')]
    .map(e => [e.id.replace('sharedfile_', ''), (e.querySelector('.workshopItemTitle, .collectionChildTitle') || e).textContent.trim().split('\n')[0]]));
  // Entree cliquable de l'ajout (publies, favoris, abonnements) : seul moyen d'ajouter depuis cette page.
  const choice = id => document.querySelector('.itemChoice[id$="_' + id + '"]');
  const plan = () => {
    const cur = current();
    const add = EXPECTED.filter(([id]) => !cur.has(id));
    return {
      cur,
      add: add,
      direct: add.filter(([id]) => !choice(id)),
      remove: [...cur].filter(([id]) => !want.has(id)),
    };
  };
  const show = () => {
    const p = plan();
    console.log('%c' + document.title, 'font-weight:bold');
    console.log('Attendus : ' + EXPECTED.length + ' | dans la collection : ' + p.cur.size);
    console.log('A AJOUTER (' + p.add.length + ', dont ' + p.direct.length + ' absents des listes de la page, ajoutes par requete directe) :');
    p.add.forEach(([id, n]) => console.log('  + ' + id + '  ' + n + (choice(id) ? '' : '  [direct]')));
    console.log('A RETIRER (' + p.remove.length + ') :'); p.remove.forEach(([id, n]) => console.log('  - ' + id + '  ' + n));
    const subs = document.querySelectorAll('#MySubscribedItems .itemChoice').length;
    if (subs >= 999) console.log('Info : la liste Abonnements de la page s\'arrete a ' + subs + ' entrees (plafond de Steam). Les articles absents de cette liste sont ajoutes par requete directe ([direct] ci-dessus) : rien a faire de plus.');
    return p;
  };
  window.collectionDiff = show;
  window.collectionApply = async ({ add = true, remove = true, delay = 700 } = {}) => {
    const p = show();
    const n = (add ? p.add.length : 0) + (remove ? p.remove.length : 0);
    if (!n) { console.log('Rien a faire.'); return 'Rien a faire.'; }
    if (!confirm(n + ' modification(s) sur cette collection : ' + (add ? p.add.length : 0) + ' ajout(s), ' + (remove ? p.remove.length : 0) + ' retrait(s). Continuer ?')) return;
    // Hors des listes (plafond de 999 abonnements) : meme requete que la page, envoyee directement.
    const addDirect = async id => {
      const r = await $J.post('https://steamcommunity.com/sharedfiles/addchild', { id: new URLSearchParams(location.search).get('id'), childid: id, sessionid: g_sessionID });
      if (r && r.success == 1) $J(r.fileType == 2 ? '#sortable_child_collections' : '#sortable_items').append(r.html);
      else console.warn('Echec (success=' + (r && r.success) + ') pour ' + id);
    };
    if (add) for (const [id, name] of p.add) {
      if (choice(id)) AddSpecifiedChildToCollection(choice(id).id, id); else await addDirect(id);
      console.log('+ ' + name); await sleep(delay);
    }
    if (remove) for (const [id, name] of p.remove) { RemoveChildFromCollection(id); console.log('- ' + name); await sleep(delay); }
    await sleep(1500);
    console.log('Termine. Controle :'); const q = show(); return 'Termine. Reste ' + q.add.length + ' a ajouter, ' + q.remove.length + ' a retirer.';
  };
  const p0 = show();
  console.log('Pour appliquer : await collectionApply()   (options : {add:false} ou {remove:false})');
  return 'Diff affiche ci-dessus : ' + p0.add.length + ' a ajouter, ' + p0.remove.length + ' a retirer.';
})();