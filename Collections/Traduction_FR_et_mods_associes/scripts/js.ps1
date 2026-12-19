param([string]$D)
$S = Split-Path -Parent $MyInvocation.MyCommand.Path
$ws = 'C:\Program Files (x86)\Steam\steamapps\workshop\content\294100'
$utf8 = New-Object System.Text.UTF8Encoding($false)
$cur = [ordered]@{}; foreach ($l in [IO.File]::ReadAllLines((Join-Path $S 'collection.tsv'), $utf8)) { $p = $l -split "`t"; $cur[$p[0]] = $p[2] }
$act = @(Import-Csv (Join-Path $S 'actions.csv') -Delimiter ';' -Encoding UTF8)
$rem = @{}; foreach ($r in $act | Where-Object action -eq 'retirer') { $rem[$r.id] = 1 }
$exp = [ordered]@{}
foreach ($k in $cur.Keys) { if (-not $rem[$k]) { $exp[$k] = $cur[$k] } }
foreach ($r in $act | Where-Object action -eq 'ajouter') { if (-not $exp.Contains($r.id)) { $exp[$r.id] = $r.titre } }
$children = [ordered]@{ '3419646323' = 'Adaptive Storage Framework [Fr]'; '3315246125' = "Collection Det's Arsenal + Traduction"; '3213536335' = "Collection Det's Xenotypes + Traduction"; '3263366322' = 'Owlchemist Mega Pack 1.5 [Fr]'; '3460486239' = 'Traductions du Bordemonde - 1.5'; '3537212042' = 'Traductions du Bordemonde'; '3212159426' = 'Vanilla traduction Mod par Mod 1.5 [Fr]'; '3295032898' = 'Vehicle Framework [Fr] v1.5'; '2766062289' = 'VGP Vegetable Garden [Fr]' }
foreach ($k in $children.Keys) { if (-not $exp.Contains($k)) { $exp[$k] = $children[$k] } }
# order: mod(s) then their translation, groups by translation title (ordre.ps1)
$ord = & (Join-Path $S 'ordre.ps1') -Exp $exp -Children ([string[]]$children.Keys)
$e2 = [ordered]@{}; foreach ($k in $ord) { $e2[$k] = $exp[$k] }; foreach ($k in $exp.Keys) { if (-not $e2.Contains($k)) { $e2[$k] = $exp[$k] } }; $exp = $e2
$t = [IO.File]::ReadAllText('D:\Jeux\Rimworld\Dibolic_FrenchModsPack\Collections\collection_Medieval.js', $utf8)
$lines = ($exp.Keys | ForEach-Object { '  ["{0}", "{1}"]' -f $_, ($exp[$_] -replace '\\', '\\' -replace '"', '\"') }) -join ",`n"
$t = [regex]::Replace($t, '(?s)const EXPECTED = \[.*?\n  \];', { param($m) "const EXPECTED = [`n$lines`n  ];" })
$t = [regex]::Replace($t, '^// Collection Steam .*$', "// Collection Steam « Traduction FR et mods associés » (3531953353) : $($exp.Count) articles attendus (collections liées comprises), généré le $(Get-Date -Format 'yyyy-MM-dd') d'après Proposition.md.", 'Multiline')
# ordering (12/12/2026): the page's own drag-and-drop (jQuery UI sortable on #sortable_items) saves the order; the script
# moves the items in the page in EXPECTED order, then calls the sortable's handler, after showing it and asking.
$orderJs = @'
  // Ordre voulu : mod(s) traduit(s) puis leur traduction, groupes par ordre alphabetique de la traduction.
  const orderState = () => {
    const ids = [...document.querySelectorAll('#sortable_items [id^=sharedfile_]')].map(e => e.id.replace('sharedfile_', ''));
    const rank = new Map(EXPECTED.map(([id], i) => [id, i]));
    const want = ids.filter(id => rank.has(id)).sort((a, b) => rank.get(a) - rank.get(b));
    const extra = ids.filter(id => !rank.has(id));
    return { ids, want, extra, ok: ids.join() === extra.concat(want).join() };
  };
  // Diagnostic : ce que la page offre pour trier (a copier si collectionOrder() echoue).
  window.collectionOrderInfo = () => {
    const box = document.getElementById('sortable_items');
    const ev = box && $J._data ? Object.keys($J._data(box, 'events') || {}) : [];
    console.log('sortable_items : ' + !!box + ' | classes : ' + (box && box.className) + ' | evenements : ' + ev.join(', ') + ' | jQuery UI sortable : ' + typeof $J.fn.sortable);
    console.log('Fonctions globales (tri, ordre, collection) : ' + Object.keys(window).filter(k => /sort|order|collection|child/i.test(k) && typeof window[k] === 'function').join(', '));
    [...document.scripts].map(s => s.src || s.textContent).filter(s => /sort|order/i.test(s)).forEach(s => {
      if (/^https?:/.test(s)) { console.log('script : ' + s); return; }
      for (const m of s.matchAll(/.{0,200}(sortable|sortorder|SortOrder|setorder|moveitem|MoveChild).{0,300}/gis)) console.log('--- extrait :\n' + m[0]);
    });
    console.log('Boutons et liens : ' + [...document.querySelectorAll('a,button,input[type=button],input[type=submit]')].map(e => (e.textContent || e.value || '').trim() + ' -> ' + (e.getAttribute('onclick') || e.getAttribute('href') || '')).filter(t => /sort|order|tri|ordre|save|enregistr/i.test(t)).join(' | '));
  };
  // Repli : retirer puis rajouter dans l'ordre les articles mal places (meme requetes que collectionApply).
  const rebuild = async (o, delay, limit) => {
    let k = 0; const cur = o.ids.filter(id => o.want.includes(id));
    while (k < cur.length && cur[k] === o.want[k]) k++;
    const moves = o.want.slice(k, limit ? k + limit : undefined);
    if (!confirm('Repli : ' + moves.length + ' articles mal places seront retires puis rajoutes dans l\'ordre (' + Math.ceil(moves.length * 2 * delay / 60000) + ' min environ). Continuer ?')) return;
    const coll = new URLSearchParams(location.search).get('id');
    for (const id of moves) {
      RemoveChildFromCollection(id); await sleep(delay);
      // Steam renvoie parfois 16 (delai depasse) ou 29 (requete en double) : nouvelles tentatives, en attendant de plus en plus
      let r = null;
      for (let tr = 1; tr <= 5; tr++) {
        try { r = await $J.post('https://steamcommunity.com/sharedfiles/addchild', { id: coll, childid: id, sessionid: g_sessionID }); } catch (e) { r = null; }
        if (r && r.success == 1) break;
        console.log('  rajout de ' + id + ' : success=' + (r && r.success) + ', nouvel essai ' + (tr + 1) + '/5 dans ' + 5 * tr + ' s');
        await sleep(5000 * tr);
      }
      if (!(r && r.success == 1)) { console.warn('Echec du rajout (success=' + (r && r.success) + ') pour ' + id + ' ' + (want.get(id) || '') + ' : arret, pour ne pas perdre d\'autres articles. Recharger la page puis collectionApply({remove:false}) et relancer collectionOrder({rebuild:true}).'); return; }
      await sleep(delay);
    }
    console.log('Termine (' + moves.length + ' articles deplaces : ' + moves.map(id => (want.get(id) || id)).join(', ') + '). Recharger la page : ils doivent etre en fin de liste ; collectionDiff() indique si l\'ordre est conforme.');
  };
  window.collectionOrder = async ({ rebuild: useRebuild = false, limit = 0, delay = 700 } = {}) => {
    const box = $J('#sortable_items');
    const o = orderState();
    if (o.ok) { console.log('Ordre deja conforme (' + o.want.length + ' articles).'); return; }
    if (useRebuild) return rebuild(o, delay, limit);
    let handler = null, kind = '';
    for (const k of ['update', 'stop']) { try { const f = box.sortable('option', k); if (typeof f === 'function') { handler = f; kind = k; break; } } catch (e) { } }
    if (!handler) {
      const ev = ($J._data && $J._data(box[0], 'events')) || {};
      console.warn("Fonction d'enregistrement de l'ordre introuvable : rien n'est modifie. Evenements de la liste : " + Object.keys(ev).join(', ') + "\nDiagnostic : collectionOrderInfo() ; repli (retirer puis rajouter dans l'ordre) : essai sur 3 articles await collectionOrder({rebuild:true, limit:3}), puis await collectionOrder({rebuild:true})");
      return;
    }
    console.log('Fonction de la page appelee apres un glisser-deposer (' + kind + ') :\n' + handler.toString().slice(0, 1500));
    if (!confirm('Ranger ' + o.want.length + ' articles (mods puis leur traduction, par ordre alphabetique de la traduction) et enregistrer avec cette fonction de la page ?')) return;
    for (const id of o.want) box.append(document.getElementById('sharedfile_' + id));
    const item = box.children().last();
    await handler.call(box[0], $J.Event('sort' + kind), { item: item, sender: null });
    await sleep(2000);
    console.log("Ordre envoye. Recharger la page puis collectionDiff() pour verifier qu'il a ete enregistre.");
  };
'@
$t = $t.Replace('  window.collectionDiff = show;', $orderJs + "`n  window.collectionDiff = show;")
$t = $t.Replace("    return p;`n  };`n  // Ordre voulu", "    const os = orderState(); console.log('Ordre : ' + (os.ok ? 'conforme' : 'a ranger (' + os.want.length + ' articles) : await collectionOrder()'));`n    return p;`n  };`n  // Ordre voulu")
$t = $t.Replace("console.log('Pour appliquer : await collectionApply()   (options : {add:false} ou {remove:false})');", "console.log('Pour appliquer : await collectionApply()   (options : {add:false} ou {remove:false}), puis await collectionOrder() pour ranger');")
[IO.File]::WriteAllText((Join-Path $D 'collection_TraductionFR.js'), $t, $utf8)
"attendus $($exp.Count) ; retirés $(@($cur.Keys | Where-Object { $rem[$_] }).Count) ; ajoutés $(@($exp.Keys | Where-Object { -not $cur.Contains($_) -and -not $children.Contains($_) }).Count)"
