// Collection Steam « Traductions françaises - Médiéval et fantastique » (FrenchPack_Medieval) : 82 objets attendus, dont le pack de la famille, generes le 2026-12-28.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3864988842", "Traductions françaises - Médiéval et fantastique"],
  ["3402935530", "[LYN] Magical Conversion Staff"],
  ["3349058179", "[RWY]Dragon\u0027s Descent: Void Dwellers"],
  ["3553500119", "ↁ House Sanguin 1.6"],
  ["3823345404", "A RimWorld of Magic: Aetheric"],
  ["2972831749", "Ancient Armory"],
  ["3039014779", "Ancient Armory for Ancients"],
  ["3472275628", "Dark Ages : Beasts and Monsters"],
  ["2963826335", "Dark Ages : Crypts and Tombs"],
  ["3028566550", "Dark Ages : Medieval Tools"],
  ["2888722722", "Det\u0027s Xenotypes - Stoneborn"],
  ["3017163907", "Divine Order"],
  ["2846348757", "Dragon Genetics"],
  ["3346930834", "DragonBond"],
  ["2026992161", "Dragons Descent"],
  ["3649257935", "Dragons Descent (Patch Guldun Biome)"],
  ["3609646528", "Epochs - Golems"],
  ["3072579620", "Epochs - Incense"],
  ["3092351095", "Epochs - Pottery"],
  ["3336544632", "Epochs - Pyrinth"],
  ["3502180016", "Epochs - Tallow"],
  ["3632363090", "Fantasy Biotech"],
  ["3068979395", "Forgotten Realms - Biotech Edition"],
  ["3092175321", "Hard Times: Hair and Beards"],
  ["2872166785", "Hooded Helms addon for Medieval Overhaul"],
  ["3312959701", "JecsLite - A RimWorld of Magic"],
  ["3394688448", "Medieval Adventures: Hunts"],
  ["3397035499", "Medieval Adventures: Implants"],
  ["3483685923", "Medieval Coastal Outfits"],
  ["3582426486", "Medieval Extras (Continued)"],
  ["2955864975", "Medieval Fantasy Themed Quest Rewards"],
  ["2942661554", "Medieval Fantasy Themed Rare Resources"],
  ["3035624471", "Medieval Fantasy Themed Relic Quests"],
  ["2883228057", "Medieval Medicines Medieval Overhaul Edition"],
  ["3219596926", "Medieval Overhaul"],
  ["3834876866", "Medieval Overhaul - Timber Keep Progress"],
  ["2942453140", "Medieval Overhaul Deep Vein Mining"],
  ["2967087032", "Medieval Overhaul Extra Signs"],
  ["2730497766", "Medieval Overhaul Tweaks"],
  ["3425601715", "Medieval Overhaul: Adaptive Storage"],
  ["3573374885", "Medieval Overhaul: Arcane Archaeologists (Continued)"],
  ["3601347953", "Medieval Overhaul: Barbarians (Continued)"],
  ["3712538846", "Medieval Overhaul: House Ignivar"],
  ["3526042587", "Medieval Overhaul: House Roxmont"],
  ["3327601396", "Medieval Overhaul: House Van Illa"],
  ["3516409179", "Medieval Overhaul: House Zahir"],
  ["3796380591", "Medieval Overhaul: QoL \u0026 Fixes"],
  ["2646321064", "Medieval Overhaul: Royalty"],
  ["2898440531", "Medieval Overhaul: Toggleable Stuff"],
  ["3455187565", "Medieval Overlap Remover"],
  ["2101545242", "Medieval Prosthetics"],
  ["3512201406", "Medieval Tailor Continued"],
  ["3464984971", "Medieval Things: Geysers"],
  ["3470308998", "Medieval Things: Medical"],
  ["3788159922", "Medieval Things: Traps"],
  ["3678496250", "Medieval Trader Airships"],
  ["3695137672", "Medieval Transport Airships"],
  ["2755501685", "Outland - Core"],
  ["2755502128", "Outland - Eastborn Empire"],
  ["2897435739", "Outland - Furniture \u0026 Decor"],
  ["2910172297", "Outland - Genetics"],
  ["2873199953", "Outland - More Floors"],
  ["2839780788", "Outland - Motz Coalition"],
  ["2839780900", "Outland - Redburn Pact"],
  ["2850840457", "Outland - Terrain"],
  ["2985460903", "Outland - Toxic Forest"],
  ["3024247203", "Outland - Vathun Nobles"],
  ["2982391372", "Possessed Weapons"],
  ["2903293603", "RimFantasy - House Doyle"],
  ["2836791007", "RimFantasy - Medieval Overhaul Edition"],
  ["3547220635", "Roo\u0027s Faun Xenotype"],
  ["3548423129", "Roo\u0027s Minotaur Xenotype"],
  ["3550835154", "Roo\u0027s Minotaur Xenotype Expanded"],
  ["3548973881", "Roo\u0027s Satyr and Faun Xenotypes Expanded"],
  ["3548322381", "Roo\u0027s Satyr Xenotype"],
  ["3833946677", "RWoM Integrations: Aetheric"],
  ["3725224779", "Stoneborn - Cuisine"],
  ["3106413957", "Stoneborn - Delights"],
  ["3172496453", "Stoneborn - Dwarven Style Pack"],
  ["3861401991", "Stoneborn - Yulespite"],
  ["3202008037", "The Profaned"],
  ["3852093405", "Van\u0027s Ogrok Xenotype"]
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