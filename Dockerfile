FROM nginx:alpine

RUN apk add --no-cache curl \
  && mkdir -p /usr/share/nginx/html/previews \
  && curl -fsSL "https://screenshot2.lovable.dev/lovp_44zxn6drsf86vbw7cwp3hxctbp/7379bec840d6d4f3479ebb7a6a9d50a1_1796479357682.png" -o /usr/share/nginx/html/previews/mvellas.png \
  && curl -fsSL "https://screenshot2.lovable.dev/lovp_52pdkexedv9x28yvg7hsxg76yq/ed4e36e63df6817dc02b1de6f17e838b_1796566778979.png" -o /usr/share/nginx/html/previews/ratioxtrade.png \
  && curl -fsSL "https://screenshot2.lovable.dev/lovp_14s5ctm97h8aav4v14s6b6my2f/3f4e41ea878e015174aa41944a1778c7_1795052751994.png" -o /usr/share/nginx/html/previews/gpjetro.png \
  && curl -fsSL "https://screenshot2.lovable.dev/lovp_60e6tzxrf39xxrdkmqphqfdy55/3d1c2c2cccda3e47cb821c75238cf161_1792111259531.png" -o /usr/share/nginx/html/previews/sniper.png \
  && curl -fsSL "https://screenshot2.lovable.dev/lovp_38dbsarpw384qby3ahpn1f2gkw/0dceb1348b2e441527ec06bd23c07304_1792614795070.png" -o /usr/share/nginx/html/previews/liora.png \
  && curl -fsSL "https://screenshot2.lovable.dev/lovp_2rsfmntmnq9e1shf8xfgn9wsv7/29491b202b7675c25027cdc48340c8c7_1789668629230.png" -o /usr/share/nginx/html/previews/quantress.png \
  && curl -fsSL "https://screenshot2.lovable.dev/b163971010d1ee16a04045e176b487ae/id-preview-7e2b3711--2abc2b0f-fde9-467f-90a0-2b2ecca8ced5.lovable.app-1788345458968.png" -o /usr/share/nginx/html/previews/compass.png \
  && apk del curl

COPY nginx.conf /etc/nginx/conf.d/default.conf
COPY public /usr/share/nginx/html

EXPOSE 80
