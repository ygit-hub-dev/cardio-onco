'use strict';
const MANIFEST = 'flutter-app-manifest';
const TEMP = 'flutter-temp-cache';
const CACHE_NAME = 'flutter-app-cache';

const RESOURCES = {"canvaskit/canvaskit.js": "8331fe38e66b3a898c4f37648aaf7ee2",
"canvaskit/canvaskit.js.symbols": "a3c9f77715b642d0437d9c275caba91e",
"canvaskit/canvaskit.wasm": "9b6a7830bf26959b200594729d73538e",
"canvaskit/chromium/canvaskit.js": "a80c765aaa8af8645c9fb1aae53f9abf",
"canvaskit/chromium/canvaskit.js.symbols": "e2d09f0e434bc118bf67dae526737d07",
"canvaskit/chromium/canvaskit.wasm": "a726e3f75a84fcdf495a15817c63a35d",
"canvaskit/skwasm.js": "8060d46e9a4901ca9991edd3a26be4f0",
"canvaskit/skwasm.js.symbols": "3a4aadf4e8141f284bd524976b1d6bdc",
"canvaskit/skwasm.wasm": "7e5f3afdd3b0747a1fd4517cea239898",
"canvaskit/skwasm_heavy.js": "740d43a6b8240ef9e23eed8c48840da4",
"canvaskit/skwasm_heavy.js.symbols": "0755b4fb399918388d71b59ad390b055",
"canvaskit/skwasm_heavy.wasm": "b0be7910760d205ea4e011458df6ee01",
"flutter.js": "24bc71911b75b5f8135c949e27a2984e",
"flutter_bootstrap.js": "538b85c1a0f9ca3f362eb7a64fcb6c22",
"index.html": "4cddeb409229c7320513afef2ea8dd74",
"/": "4cddeb409229c7320513afef2ea8dd74",
"main.dart.js": "a6c90be7761956d6d0d5c66f2afa84b3",
"version.json": "939ef849cc1dd7aadccd779de944a1d0",
"assets/assets/guidelines/therapies.json": "e4101f15e0d69d8b998c9c841a7abdf6",
"assets/assets/data/molecules.json": "0bfaa8deaa2c4626bf4c737a75204fc0",
"assets/assets/images/bcrabl/table11.2.png": "f5d6296f9f0ead2bbf8ff4b5bd1463a2",
"assets/assets/images/bcrabl/table11.1.png": "ad4615298af3d6dd3124efc0f3bc9c15",
"assets/assets/images/bcrabl/protocol.png": "07b26079e3d984cbe19364b510d52929",
"assets/assets/images/bcrabl/tox_matrix.png": "48383f18d46c4b84bc52b71421735291",
"assets/assets/images/anthracyclines/anthra_table7.2.png": "0cf8ed40ad457094197a5223334a4fba",
"assets/assets/images/anthracyclines/anthra_table7.1.png": "c65849769af318dda5a1a0e736b3ce1a",
"assets/assets/images/anthracyclines/anthra_figure10.png": "3e316fcd8c01e23cb1c0217304a76972",
"assets/assets/images/her2/her2_table8.3.png": "f683bf1fe55ef18a460fec4ae6a765ee",
"assets/assets/images/her2/her2_table8.1.png": "f147b7550760b01e9018bad3fd13266f",
"assets/assets/images/her2/her2_table8.2.png": "32114624ed9efef1d5c5acbe12c16094",
"assets/assets/images/her2/her2_figure11.png": "1fe974863a8f41fc478d8e4d66bbbcec",
"assets/assets/images/vegfi/vegfi_table10.2.png": "211cd4e11a20d84eadb42a7bca9db9d7",
"assets/assets/images/vegfi/vegfi_figure13.png": "650778b6e07f952c7377bcd95d4178a8",
"assets/assets/images/vegfi/vegfi_figure12.png": "97babb1ed8f274fceef0418b79632e47",
"assets/assets/images/vegfi/vegfi_table10.1.png": "64e1e9930a41bdda8f643063df7c9342",
"assets/assets/images/alk_egfr/alk_egfr_figure22.png": "3f0de45db2836086d308bfc71b8b30f0",
"assets/assets/images/alk_egfr/alk_egfr_table19.png": "f9a1e0b50251eb483971c82b9bc8b552",
"assets/assets/images/androgen/androgen_figure21.png": "84887eddc15b1fd8bf89769fdcfa0398",
"assets/assets/images/androgen/androgen_table16.png": "d4035cadbb9ebe030538af0ee8442edb",
"assets/assets/images/btki/btki_table12.2.png": "a58ed7539dfcd35d768a242009af2d25",
"assets/assets/images/btki/btki_table12.1.png": "502c00f2fa820e4a83f3ca27101e2ffc",
"assets/assets/images/breast_hormone/breast_hormone_table17.png": "88df316f2ae760c615a87a7573f06711",
"assets/assets/images/cdk46/cdk46_table18.png": "2e2816eb2259a683ea0c384a2ebd33ae",
"assets/assets/images/5fu/5fu_table9.png": "9ba9c02931157bda119b4c60cd32516d",
"assets/assets/images/ici/ici_figure20.png": "bef1ad785b5ef03b42cfb7e0b83acc2d",
"assets/assets/images/ici/ici_table15.2.png": "c5476ac54840a0c3184a447c101c37e4",
"assets/assets/images/ici/ici_table15.1.png": "77bb8ca5f65eeb3fdd7f40727b7254d0",
"assets/assets/images/mm/mm_table13.3.png": "032d710e36c46cfe69ad119bed4feb47",
"assets/assets/images/mm/mm_table13.1.png": "3fa19645a7d3c82eb571cf663d3c9c14",
"assets/assets/images/mm/mm_table13.4.png": "619783baed7bfeb6603ef857e7cca49e",
"assets/assets/images/mm/mm_table13.2.png": "44f315cc3e67394f42d3fc387c475dd5",
"assets/assets/images/mm/mm_figure17.png": "27fbe5d9dd374b232ffd0f5f6f0a8fb0",
"assets/assets/images/mm/mm_figure16.png": "583e7058e7ed15e7ee5c02dfcfefbbbd",
"assets/assets/images/mm/mm_figure18.png": "e752e7a76a68c424209f8026ff7a0ccc",
"assets/assets/images/rafmek/rafmek_figure19.png": "90731aa5a35364fae86633504b128ffd",
"assets/assets/images/rafmek/rafmek_table14.png": "ba2a0b54a35eb81deff9d9574e1d235f",
"assets/fonts/MaterialIcons-Regular.otf": "59cc04a51a4bb4ec08fa3778b0fb490c",
"assets/shaders/stretch_effect.frag": "40d68efbbf360632f614c731219e95f0",
"assets/shaders/ink_sparkle.frag": "ecc85a2e95f5e9f53123dcaf8cb9b6ce",
"assets/AssetManifest.bin": "d49442732e57e6d65941841fff1e4490",
"assets/AssetManifest.bin.json": "d6bfa24c198ddc5bac074e296f2cf0e0",
"assets/FontManifest.json": "7b2a36307916a9721811788013e65289",
"assets/NOTICES": "da7c6fb980e80992925ccd4e3ac327a1",
"favicon.png": "5dcef449791fa27946b3d35ad8803796",
"icons/Icon-192.png": "ac9a721a12bbc803b44f645561ecb1e1",
"icons/Icon-512.png": "96e752610906ba2a93c65f8abe1645f1",
"icons/Icon-maskable-192.png": "c457ef57daa1d16f64b27b786ec2ea3c",
"icons/Icon-maskable-512.png": "301a7604d45b3e739efc881eb04896ea",
"manifest.json": "abcf7c36ff5769cce08e72fc8456d963"};
// The application shell files that are downloaded before a service worker can
// start.
const CORE = ["main.dart.js",
"index.html",
"flutter_bootstrap.js",
"assets/AssetManifest.bin.json",
"assets/FontManifest.json"];

// During install, the TEMP cache is populated with the application shell files.
self.addEventListener("install", (event) => {
  self.skipWaiting();
  return event.waitUntil(
    caches.open(TEMP).then((cache) => {
      return cache.addAll(
        CORE.map((value) => new Request(value, {'cache': 'reload'})));
    })
  );
});
// During activate, the cache is populated with the temp files downloaded in
// install. If this service worker is upgrading from one with a saved
// MANIFEST, then use this to retain unchanged resource files.
self.addEventListener("activate", function(event) {
  return event.waitUntil(async function() {
    try {
      var contentCache = await caches.open(CACHE_NAME);
      var tempCache = await caches.open(TEMP);
      var manifestCache = await caches.open(MANIFEST);
      var manifest = await manifestCache.match('manifest');
      // When there is no prior manifest, clear the entire cache.
      if (!manifest) {
        await caches.delete(CACHE_NAME);
        contentCache = await caches.open(CACHE_NAME);
        for (var request of await tempCache.keys()) {
          var response = await tempCache.match(request);
          await contentCache.put(request, response);
        }
        await caches.delete(TEMP);
        // Save the manifest to make future upgrades efficient.
        await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
        // Claim client to enable caching on first launch
        self.clients.claim();
        return;
      }
      var oldManifest = await manifest.json();
      var origin = self.location.origin;
      for (var request of await contentCache.keys()) {
        var key = request.url.substring(origin.length + 1);
        if (key == "") {
          key = "/";
        }
        // If a resource from the old manifest is not in the new cache, or if
        // the MD5 sum has changed, delete it. Otherwise the resource is left
        // in the cache and can be reused by the new service worker.
        if (!RESOURCES[key] || RESOURCES[key] != oldManifest[key]) {
          await contentCache.delete(request);
        }
      }
      // Populate the cache with the app shell TEMP files, potentially overwriting
      // cache files preserved above.
      for (var request of await tempCache.keys()) {
        var response = await tempCache.match(request);
        await contentCache.put(request, response);
      }
      await caches.delete(TEMP);
      // Save the manifest to make future upgrades efficient.
      await manifestCache.put('manifest', new Response(JSON.stringify(RESOURCES)));
      // Claim client to enable caching on first launch
      self.clients.claim();
      return;
    } catch (err) {
      // On an unhandled exception the state of the cache cannot be guaranteed.
      console.error('Failed to upgrade service worker: ' + err);
      await caches.delete(CACHE_NAME);
      await caches.delete(TEMP);
      await caches.delete(MANIFEST);
    }
  }());
});
// The fetch handler redirects requests for RESOURCE files to the service
// worker cache.
self.addEventListener("fetch", (event) => {
  if (event.request.method !== 'GET') {
    return;
  }
  var origin = self.location.origin;
  var key = event.request.url.substring(origin.length + 1);
  // Redirect URLs to the index.html
  if (key.indexOf('?v=') != -1) {
    key = key.split('?v=')[0];
  }
  if (event.request.url == origin || event.request.url.startsWith(origin + '/#') || key == '') {
    key = '/';
  }
  // If the URL is not the RESOURCE list then return to signal that the
  // browser should take over.
  if (!RESOURCES[key]) {
    return;
  }
  // If the URL is the index.html, perform an online-first request.
  if (key == '/') {
    return onlineFirst(event);
  }
  event.respondWith(caches.open(CACHE_NAME)
    .then((cache) =>  {
      return cache.match(event.request).then((response) => {
        // Either respond with the cached resource, or perform a fetch and
        // lazily populate the cache only if the resource was successfully fetched.
        return response || fetch(event.request).then((response) => {
          if (response && Boolean(response.ok)) {
            cache.put(event.request, response.clone());
          }
          return response;
        });
      })
    })
  );
});
self.addEventListener('message', (event) => {
  // SkipWaiting can be used to immediately activate a waiting service worker.
  // This will also require a page refresh triggered by the main worker.
  if (event.data === 'skipWaiting') {
    self.skipWaiting();
    return;
  }
  if (event.data === 'downloadOffline') {
    downloadOffline();
    return;
  }
});
// Download offline will check the RESOURCES for all files not in the cache
// and populate them.
async function downloadOffline() {
  var resources = [];
  var contentCache = await caches.open(CACHE_NAME);
  var currentContent = {};
  for (var request of await contentCache.keys()) {
    var key = request.url.substring(origin.length + 1);
    if (key == "") {
      key = "/";
    }
    currentContent[key] = true;
  }
  for (var resourceKey of Object.keys(RESOURCES)) {
    if (!currentContent[resourceKey]) {
      resources.push(resourceKey);
    }
  }
  return contentCache.addAll(resources);
}
// Attempt to download the resource online before falling back to
// the offline cache.
function onlineFirst(event) {
  return event.respondWith(
    fetch(event.request).then((response) => {
      return caches.open(CACHE_NAME).then((cache) => {
        cache.put(event.request, response.clone());
        return response;
      });
    }).catch((error) => {
      return caches.open(CACHE_NAME).then((cache) => {
        return cache.match(event.request).then((response) => {
          if (response != null) {
            return response;
          }
          throw error;
        });
      });
    })
  );
}
