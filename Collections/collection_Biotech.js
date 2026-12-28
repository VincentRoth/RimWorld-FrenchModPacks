// Collection Steam « Traductions françaises - Biotech (gènes, mécanoïdes, enfants) » (FrenchPack_Biotech) : 75 objets attendus, dont le pack de la famille, generes le 2026-12-28.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3864780836", "Traductions françaises - Biotech (gènes, mécanoïdes, enfants)"],
  ["3807734021", "[DR] Mechanitor: Resonance"],
  ["3556584966", "[WYD] Worthless Mechanoids"],
  ["3461060466", "1trickPwnyta\u0027s Biotech Patch"],
  ["3792325789", "Apex Mechanoids"],
  ["2995858859", "Archotech Genetics"],
  ["3046776238", "Better Gene Inheritance"],
  ["3548641009", "Better Gene Processor UI"],
  ["2883414707", "Biotech Capacitor Genes - Balanced"],
  ["3068703838", "Caravans Can Clean"],
  ["3000770956", "Childhood Backstories"],
  ["2881251736", "Civilian Mechlord Apparel"],
  ["3199692643", "Det\u0027s Xenotypes - Avaloi"],
  ["3146564944", "Det\u0027s Xenotypes - Boglegs"],
  ["3429572581", "Det\u0027s Xenotypes - Brawnum"],
  ["3545293786", "Det\u0027s Xenotypes - Buzzers"],
  ["3530817307", "Det\u0027s Xenotypes - Half-foot"],
  ["3376864722", "Det\u0027s Xenotypes - Keshig"],
  ["3140248688", "Det\u0027s Xenotypes - Venators"],
  ["3528688935", "Discover Ancient Mechanitor Complex Ritual"],
  ["3112549163", "EBSG Framework"],
  ["3793204027", "Enemy Mechanitors"],
  ["3551263267", "Enhanced Vat Learning"],
  ["3653150966", "Erin\u0027s Auraeyl"],
  ["3634476681", "Expensive Mechlink"],
  ["2951046734", "Expertise Augmentation"],
  ["2882398184", "Forien\u0027s Naturalize Genome"],
  ["3016454783", "Gene Extractor Tiers"],
  ["3352773112", "Gene Fabrication"],
  ["3673202834", "Gene Ledger"],
  ["3264344552", "Gene Nodes - Genes for Sale"],
  ["2886375137", "Gene Trader"],
  ["3498759997", "Genetic Heads Framework for [NL] Facial Animation"],
  ["3694372857", "Genetics! Mushkin"],
  ["3823316511", "Growth Moment Reroll"],
  ["3731578104", "Helicopter Parenting"],
  ["3551840130", "Inclusive Skin Tones Redux"],
  ["2918091446", "Inject Genes"],
  ["3621142018", "juc - Gene Assembler Visualizer"],
  ["3841240775", "Lazarus Mechanisation"],
  ["3832712869", "Less Deadly Dependency"],
  ["3332603923", "Mech Charger Booster"],
  ["3268299107", "Mech Work Tab"],
  ["3417287863", "Mechanitor Encounters"],
  ["3840878087", "Mechanitor Resonance: Universal Mech Analysis"],
  ["3807991902", "Mechanoid Caravans: Rewritten"],
  ["3585375106", "Mechanoid Waiter"],
  ["3824378660", "Mechlink Reinforcement"],
  ["3673826701", "Mechs Command Range by Psychic Sensitivity"],
  ["3221817080", "Mechtech Trader"],
  ["3594203214", "More Immersive Children"],
  ["3617531776", "Necro Gene Extractor Tiers"],
  ["3748616879", "Nonlethal Ripscanner"],
  ["2883683444", "Oops All Gene Banks"],
  ["3677441895", "Orphanage and Daycare (Continued)"],
  ["3530918349", "Pregnancy Attitude"],
  ["3617867097", "Psilocap Genes"],
  ["3113691710", "Psychic Bond Tweaks"],
  ["3437352835", "Random Spawning Genes"],
  ["3131996691", "ReSplice: Charmweavers"],
  ["3236303965", "ReSplice: Core"],
  ["2882468335", "Resurrect Enemy Mechanoids"],
  ["2884586228", "Sanguophage Feed Relationship"],
  ["2879306896", "Show Fertility on Health Tab"],
  ["3646000311", "Spite the Sky: Fer\u0027Liebor Xenotype"],
  ["3809847238", "The Gilded Spiral - Brimstone Angels"],
  ["3684159046", "The Gilded Spiral - Spiralborn Xenotype"],
  ["2881720620", "Tribal Crib"],
  ["3521193199", "Tunnelers ARE deep drills"],
  ["2905707100", "Vanilla Genes Rebalanced"],
  ["3291512381", "Wastepack Cremating"],
  ["2888380373", "WVC - Work Modes"],
  ["3617149813", "Xenoforge Gene Pack"],
  ["3710012135", "Xenotype Summary"],
  ["3504402340", "Xenotype Xenogerms (Continued)"]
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