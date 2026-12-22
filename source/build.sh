#!/bin/sh
# Turns daybook.html into the installable website in site/
sed -e '/<meta name="claude:search"/d' -e 's|^<style>$|<meta name="description" content="Your day, week and year in one planner.">\n<meta name="theme-color" content="#000000">\n<meta name="robots" content="noindex">\n<link rel="manifest" href="manifest.webmanifest">\n<link rel="icon" type="image/png" href="icon-192.png">\n<link rel="apple-touch-icon" href="apple-touch-icon.png">\n<meta name="apple-mobile-web-app-capable" content="yes">\n<meta name="mobile-web-app-capable" content="yes">\n<meta name="apple-mobile-web-app-title" content="Daybook">\n<meta name="apple-mobile-web-app-status-bar-style" content="black-translucent">\n&|' \
 -e "s|^</script>$|if('serviceWorker'in navigator)navigator.serviceWorker.register('sw.js').catch(()=>{});navigator.storage?.persist?.();\n&|" daybook.html > site/index.html

# keep a copy of the source in the repo
mkdir -p site/source && cp daybook.html build.sh site/source/
