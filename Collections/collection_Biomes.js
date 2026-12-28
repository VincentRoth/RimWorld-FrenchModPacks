// Collection Steam « Traductions françaises - Biomes, plantes et animaux » (FrenchPack_Biomes) : 42 objets attendus, dont le pack de la famille, generes le 2026-12-28.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3864780354", "Traductions françaises - Biomes, plantes et animaux"],
  ["3532501549", "[TW1.6]幻彩林地 Rainbow forest"],
  ["3615947527", "Anima Wood - Pale Retexture"],
  ["2923819601", "Anima Wood (Continued)"],
  ["3821183602", "Animal Tab — Unofficial Update"],
  ["3535674283", "Biome Compatibility Project"],
  ["2814391846", "Biome Transitions"],
  ["3745522952", "Biomes! Bees"],
  ["2969748433", "Biomes! Caverns"],
  ["3829639699", "Biomes! Caverns - Medieval Overhaul Patch"],
  ["2038000893", "Biomes! Core"],
  ["3100958580", "Biomes! Fossils"],
  ["2038001322", "Biomes! Islands"],
  ["2538518381", "Biomes! Oasis"],
  ["3390196656", "Biomes! Polluted Lands"],
  ["2860715703", "Biomes! Prehistoric"],
  ["2854310627", "Caravan Item Selection Enhanced"],
  ["3537970831", "Choose Where To Land"],
  ["3771997038", "Dont Leave it Behind"],
  ["3400548142", "Fabled Cervidae"],
  ["3434704477", "Faunapedia"],
  ["2773943594", "Geological Landforms"],
  ["3674332861", "Giddy-Up 2 - Continued"],
  ["3820121803", "Giddy-Up 2: Take Flight"],
  ["3607066070", "Gulden Biome (Continued)"],
  ["3551839891", "Infestations Spawn in Darkness (Continued)"],
  ["3610547241", "LandingZone"],
  ["3037074487", "Linked Planters"],
  ["3821501825", "Map Expander"],
  ["3538082807", "Meals On Wheels - Continued"],
  ["3497911030", "Meatleaf"],
  ["2558978295", "More filters for animals\u0027 pen"],
  ["3453878341", "More Milkable and Shearable Animals"],
  ["2849164933", "More Thrumbos (Retextured)"],
  ["3537788184", "Mythic Ages: Megafauna Bestiary"],
  ["3685058533", "Nice Plants Menu"],
  ["2260097569", "ReGrowth 2"],
  ["2981924439", "ReGrowth: Boiling"],
  ["3528503211", "Scattered Stones 1.7"],
  ["3791374402", "Truly Anything in Hydroponics"],
  ["3534169351", "Use Bedrolls - Continued"],
  ["3726763999", "新スランボ! (New Thrumbos!)"]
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