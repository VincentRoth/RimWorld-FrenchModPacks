// Collection Steam « Traductions françaises - Haute technologie » (FrenchPack_HighTech) : 15 objets attendus, dont le pack de la famille, generes le 2026-12-29.
// A coller dans la console de la page « Modifier la collection » (.../sharedfiles/managecollection/?id=...),
// connecte en proprietaire. Affiche le diff ; ne modifie rien tant que collectionApply() n'est pas appele.
(() => {
  const EXPECTED = [
  ["3864782302", "Traductions françaises - Haute technologie"],
  ["3760923537", "CeleTech Arsenal - Shuttle Extension"],
  ["3793549083", "CeleTech Arsenal Expanded"],
  ["3446237098", "CeleTech Arsenal MKIII"],
  ["3815639158", "CeleTech Arsenal MKIII - Integrated Bionic Organs"],
  ["3529844914", "CeleTech Faction"],
  ["3503450120", "CeleTech Subsonic Disruptor"],
  ["3466051591", "Fray of the Fog"],
  ["3726804813", "Hacking Expansion: Research Overhaul"],
  ["3601719516", "Sunset Technology 3"],
  ["3221550806", "Ushankas Biological Warfare"],
  ["3522676478", "Ushankas Glittertech Expansion"],
  ["3573344880", "Ushankas Hacking Expansion"],
  ["3227008885", "Ushankas Luciferium Expansion"],
  ["3531035748", "Ushankas Necroa Archovirus"]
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