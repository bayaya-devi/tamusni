-- Guarded translation repairs. Original values are retained in the production backup.
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-content-ai-act-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='content-ai-act' AND locale='en';
UPDATE content_translations SET title='AI Act: what has changed in transparency obligations since August 2026',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='content-ai-act' AND locale='en' AND title='AI Act: what the transparency obligations have changed since August 2026';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-content-ai-act-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='content-ai-act' AND locale='es';
UPDATE content_translations_extra SET title='Ley de IA: qué efectos tienen las obligaciones de transparencia desde agosto de 2026',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='content-ai-act' AND locale='es' AND title='Ley de IA: qué cambian las obligaciones de transparencia desde agosto de 2026';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-content-ai-act-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='content-ai-act' AND locale='pt';
UPDATE content_translations_extra SET title='Lei da IA: o que mudou com as obrigações de transparência desde agosto de 2026',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='content-ai-act' AND locale='pt' AND title='Lei da IA: o que mudam as obrigações de transparência desde agosto de 2026';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-30f3467f-a121-4dc0-8690-ec1c210eadf4-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='30f3467f-a121-4dc0-8690-ec1c210eadf4' AND locale='ar';
UPDATE content_translations SET body='في 8 أكتوبر 2026، أصدرت وكالة الأمن السيبراني والبنية التحتية (CISA) إشعارًا حول عدة ثغرات حرجة في برنامج Satel Netco Design، المستخدم في بنية الاتصالات وأنظمة التحكم الصناعية. تتضمن الإصدارات قبل 2.1.7 أربع ثغرات رئيسية حُدّدت بالأرقام CVE‑2026‑105269، CVE‑2026‑104628، CVE‑2026‑105275، وCVE‑2026‑101024.

الخلل الأول، CVE‑2026‑105269، هو ثغرة XSS مخزنة. يمكن لمستخدم مصادق عليه يمتلك امتيازات مشغل الشبكة تخزين محتوى غير مُرشَّح يُعرض دون تحييد. عند عرض هذا المحتوى من قبل مستخدم آخر، يمكن تنفيذ نص خبيث في متصفحه، ما يهدد أمان واجهة المستخدم.

الخلل الثاني، CVE‑2026‑104628، يتعلق بتعبير نمطي غير فعال. يمكن لمستخدم مصادق عليه يمتلك امتيازات المشاهدة تقديم استعلام بحث مُصمم خصيصًا يسبب معالجة مفرطة، ما قد يؤدي إلى تدهور الخدمة أو انقطاعها.

الخللان الأخيران، CVE‑2026‑105275 وCVE‑2026‑101024، هما ثغرات تجاوز المسار النسبي. يؤثر الأول على وظيفة استيراد البيانات، مما يتيح للمستخدم المصادق عليه الوصول إلى مسارات ملفات خارج الدليل المقصود. يؤثر الثاني على وظيفة تصدير البيانات، مما يسمح بكتابة محتوى متأثر بالمهاجم إلى مواقع نظام الملفات المتاحة للتطبيق. في بعض الحالات، يمكن أن تؤدي هذه الإجراءات إلى تنفيذ كود عشوائي.

توصي Satel بتحديث إلى الإصدار 2.1.7، الذي يصلح جميع الثغرات المعروفة. لم تُبلَّغ CISA بأي حادثة استغلال علني حتى الآن، لكن درجة الخطورة (مؤشر CVSS يصل إلى 8.8) تستدعي اتخاذ إجراءات سريعة.

بالإضافة إلى ذلك، تنصح CISA بتقليل تعرض أجهزة التحكم الصناعية للشبكة، بوضعها خلف جدران حماية، واستخدام VPN آمنة للوصول عن بُعد. يُنصح أيضًا باتباع أفضل ممارسات الأمن السيبراني، مثل تحديث البرامج بانتظام، ومراقبة السجلات، وتدريب الموظفين على مخاطر الهندسة الاجتماعية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='30f3467f-a121-4dc0-8690-ec1c210eadf4' AND locale='ar' AND body='في 8 أكتوبر 2026، أصدرت وكالة الأمن السيبراني والبنية التحتية (CISA) إشعارًا حول عدة ثغرات حرجة في برنامج Satel Netco Design، المستخدم في بنية الاتصالات وأنظمة التحكم الصناعية. تتضمن الإصدارات قبل 2.1.7 أربع أخطاء رئيسية تم تحديدها برقم CVE‑2026‑105269، CVE‑2026‑104628، CVE‑2026‑105275، وCVE‑2026‑101024.

الخلل الأول، CVE‑2026‑105269، هو ثغرة XSS مخزنة. يمكن لمستخدم مصادق عليه يمتلك امتيازات مشغل الشبكة تخزين محتوى غير مُصنَّف يُعرض دون تحييد. عند عرض هذا المحتوى من قبل مستخدم آخر، يمكن تنفيذ نص خبيث في متصفحه، ما يهدد أمان واجهة المستخدم.

الخلل الثاني، CVE‑2026‑104628، يتعلق بتعقيد تعبير نمطي غير فعال. يمكن لمستخدم مصادق عليه يمتلك امتيازات المشاهدة تقديم استعلام بحث مُصمم خصيصًا يسبب معالجة مفرطة، ما قد يؤدي إلى تدهور الخدمة أو انقطاعها.

الخللان الأخيران، CVE‑2026‑105275 وCVE‑2026‑101024، هما ثغرات تجاوز المسار النسبي. يؤثر الأول على وظيفة استيراد البيانات، مما يتيح للمستخدم المصادق عليه الوصول إلى مسارات ملفات خارج الدليل المقصود. يؤثر الثاني على وظيفة تصدير البيانات، مما يسمح بكتابة محتوى متأثر بالهاجم إلى مواقع نظام الملفات المتاحة للتطبيق. في بعض الحالات، يمكن أن تؤدي هذه الإجراءات إلى تنفيذ كود عشوائي.

توصي Satel بتحديث إلى الإصدار 2.1.7، الذي يصلح جميع الثغرات المعروفة. لم يُبلغ CISA عن أي استغلال عام حتى الآن، لكن درجة الخطورة (مؤشر CVSS يصل إلى 8.8) تستدعي اتخاذ إجراءات سريعة.

بالإضافة إلى ذلك، تنصح CISA بتقليل تعرض أجهزة التحكم الصناعية للشبكة، بوضعها خلف جدران حماية، واستخدام VPN آمنة للوصول عن بُعد. يُنصح أيضًا باتباع أفضل ممارسات الأمن السيبراني، مثل تحديث البرامج بانتظام، ومراقبة السجلات، وتدريب الموظفين على مخاطر الهندسة الاجتماعية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-30f3467f-a121-4dc0-8690-ec1c210eadf4-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='30f3467f-a121-4dc0-8690-ec1c210eadf4' AND locale='es';
UPDATE content_translations_extra SET body='El 8 de octubre de 2026, la Agencia de Seguridad Cibernética e Infraestructura (CISA) emitió una alerta sobre varias vulnerabilidades críticas en Satel Netco Design, un software utilizado en infraestructuras de comunicación y control industrial. Las versiones anteriores a 2.1.7 contienen cuatro fallas importantes identificadas por CVE‑2026‑105269, CVE‑2026‑104628, CVE‑2026‑105275 y CVE‑2026‑101024.

La primera falla, CVE‑2026‑105269, es una vulnerabilidad de XSS almacenada. Un usuario autenticado con privilegios de Operador de Red puede almacenar contenido no filtrado que se renderiza sin neutralización. Cuando otro usuario visualiza este contenido, un script malicioso puede ejecutarse en su navegador, comprometiendo la seguridad de la interfaz de usuario.

La segunda falla, CVE‑2026‑104628, implica una expresión regular ineficiente. Un usuario autenticado con privilegios de Visualizador puede enviar una consulta de búsqueda especialmente diseñada que provoca un procesamiento excesivo, lo que puede llevar a la degradación del servicio o a una denegación de servicio.

Las dos últimas fallas, CVE‑2026‑105275 y CVE‑2026‑101024, son vulnerabilidades de recorrido de ruta relativa. La primera afecta la función de importación de datos, permitiendo a un usuario autenticado acceder a rutas de archivos fuera del directorio previsto. La segunda afecta la función de exportación de datos, permitiendo que el contenido influenciado por el atacante se escriba en ubicaciones del sistema de archivos accesibles para la aplicación. En algunos casos, estas acciones pueden llevar a la ejecución de código arbitrario.

Satel recomienda actualizar a la versión 2.1.7, que corrige todas las vulnerabilidades conocidas. Hasta la fecha, no se ha notificado a CISA ningún incidente de explotación pública, pero la gravedad (puntuaciones CVSS de hasta 8.8) justifica una acción rápida.

Además, CISA aconseja reducir la exposición de red de los dispositivos de control industrial, colocándolos detrás de cortafuegos y utilizando VPN seguras para el acceso remoto. También se recomienda seguir las mejores prácticas de ciberseguridad, como actualizaciones regulares de software, monitoreo de registros y capacitación del personal contra la ingeniería social.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='30f3467f-a121-4dc0-8690-ec1c210eadf4' AND locale='es' AND body='El 8 de octubre de 2026, la Agencia de Seguridad Cibernética e Infraestructura (CISA) emitió una alerta sobre varias vulnerabilidades críticas en Satel Netco Design, un software utilizado en infraestructuras de comunicación y control industrial. Las versiones anteriores a 2.1.7 contienen cuatro fallas importantes identificadas por CVE‑2026‑105269, CVE‑2026‑104628, CVE‑2026‑105275 y CVE‑2026‑101024.

La primera falla, CVE‑2026‑105269, es una vulnerabilidad de XSS almacenada. Un usuario autenticado con privilegios de Operador de Red puede almacenar contenido no filtrado que se renderiza sin neutralización. Cuando otro usuario visualiza este contenido, un script malicioso puede ejecutarse en su navegador, comprometiendo la seguridad de la interfaz de usuario.

La segunda falla, CVE‑2026‑104628, implica una expresión regular ineficiente. Un usuario autenticado con privilegios de Visualizador puede enviar una consulta de búsqueda especialmente diseñada que provoca un procesamiento excesivo, lo que puede llevar a la degradación del servicio o a un denegado de servicio.

Las dos últimas fallas, CVE‑2026‑105275 y CVE‑2026‑101024, son vulnerabilidades de recorrido de ruta relativa. La primera afecta la función de importación de datos, permitiendo a un usuario autenticado acceder a rutas de archivos fuera del directorio previsto. La segunda afecta la función de exportación de datos, permitiendo que el contenido influenciado por el atacante se escriba en ubicaciones del sistema de archivos accesibles para la aplicación. En algunos casos, estas acciones pueden llevar a la ejecución de código arbitrario.

Satel recomienda actualizar a la versión 2.1.7, que corrige todas las vulnerabilidades conocidas. Hasta la fecha, CISA no ha informado de ningún aprovechamiento público, pero la gravedad (puntuaciones CVSS de hasta 8.8) justifica una acción rápida.

Además, CISA aconseja reducir la exposición de red de los dispositivos de control industrial, colocándolos detrás de cortafuegos y utilizando VPN seguras para el acceso remoto. También se recomienda seguir las mejores prácticas de ciberseguridad, como actualizaciones regulares de software, monitoreo de registros y capacitación del personal contra la ingeniería social.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-30f3467f-a121-4dc0-8690-ec1c210eadf4-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='30f3467f-a121-4dc0-8690-ec1c210eadf4' AND locale='pt';
UPDATE content_translations_extra SET body='Em 8 de outubro de 2026, a Agência de Segurança Cibernética e Infraestrutura (CISA) publicou um alerta sobre várias vulnerabilidades críticas no Satel Netco Design, um software usado em infraestruturas de comunicação e controle industrial. Versões anteriores à 2.1.7 contêm quatro falhas principais identificadas pelos números CVE‑2026‑105269, CVE‑2026‑104628, CVE‑2026‑105275 e CVE‑2026‑101024.

A primeira falha, CVE‑2026‑105269, é uma vulnerabilidade de XSS armazenada. Um usuário autenticado com privilégios de Operador de Rede pode armazenar conteúdo não filtrado que é renderizado sem neutralização. Quando outro usuário visualiza esse conteúdo, um script malicioso pode ser executado em seu navegador, comprometendo a segurança da interface do usuário.

A segunda falha, CVE‑2026‑104628, envolve uma expressão regular ineficiente. Um usuário autenticado com privilégios de Visualizador pode enviar uma consulta de pesquisa especialmente projetada que causa processamento excessivo, potencialmente levando à degradação do serviço ou a uma negação de serviço.

As duas últimas falhas, CVE‑2026‑105275 e CVE‑2026‑101024, são falhas de travessia de caminho relativo. A primeira afeta a função de importação de dados, permitindo que um usuário autenticado acesse caminhos de arquivos fora do diretório previsto. A segunda afeta a função de exportação de dados, permitindo que o conteúdo influenciado pelo atacante seja escrito em locais do sistema de arquivos acessíveis ao aplicativo. Em alguns casos, essas ações podem levar à execução de código arbitrário.

A Satel recomenda atualizar para a versão 2.1.7, que corrige todas as vulnerabilidades conhecidas. Até o momento, nenhum incidente de exploração pública foi relatado à CISA, mas a gravidade (pontuações CVSS de até 8,8) justifica uma ação rápida.

Além disso, a CISA aconselha a reduzir a exposição de rede dos dispositivos de controle industrial, colocando-os atrás de firewalls e usando VPNs seguras para acesso remoto. Também se recomenda seguir as melhores práticas de cibersegurança, como atualizações regulares de software, monitoramento de logs e treinamento de pessoal contra engenharia social.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='30f3467f-a121-4dc0-8690-ec1c210eadf4' AND locale='pt' AND body='Em 8 de outubro de 2026, a Agência de Segurança Cibernética e Infraestrutura (CISA) publicou um alerta sobre várias vulnerabilidades críticas no Satel Netco Design, um software usado em infraestruturas de comunicação e controle industrial. Versões anteriores à 2.1.7 contêm quatro falhas principais identificadas pelos números CVE‑2026‑105269, CVE‑2026‑104628, CVE‑2026‑105275 e CVE‑2026‑101024.

A primeira falha, CVE‑2026‑105269, é uma vulnerabilidade de XSS armazenada. Um usuário autenticado com privilégios de Operador de Rede pode armazenar conteúdo não filtrado que é renderizado sem neutralização. Quando outro usuário visualiza esse conteúdo, um script malicioso pode ser executado em seu navegador, comprometendo a segurança da interface do usuário.

A segunda falha, CVE‑2026‑104628, envolve uma expressão regular ineficiente. Um usuário autenticado com privilégios de Visualizador pode enviar uma consulta de pesquisa especialmente projetada que causa processamento excessivo, potencialmente levando à degradação do serviço ou a uma negação de serviço.

As duas últimas falhas, CVE‑2026‑105275 e CVE‑2026‑101024, são falhas de travessia de caminho relativo. A primeira afeta a função de importação de dados, permitindo que um usuário autenticado acesse caminhos de arquivos fora do diretório previsto. A segunda afeta a função de exportação de dados, permitindo que o conteúdo influenciado pelo atacante seja escrito em locais do sistema de arquivos acessíveis ao aplicativo. Em alguns casos, essas ações podem levar à execução de código arbitrário.

A Satel recomenda atualizar para a versão 2.1.7, que corrige todas as vulnerabilidades conhecidas. Até o momento, a CISA não relatou nenhum aproveitamento público, mas a gravidade (pontuações CVSS de até 8,8) justifica uma ação rápida.

Além disso, a CISA aconselha a reduzir a exposição de rede dos dispositivos de controle industrial, colocando-os atrás de firewalls e usando VPNs seguras para acesso remoto. Também se recomenda seguir as melhores práticas de cibersegurança, como atualizações regulares de software, monitoramento de logs e treinamento de pessoal contra engenharia social.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-sarsat-rescue-2026-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-sarsat-rescue-2026' AND locale='ar';
UPDATE content_translations SET body='في عام 2024، وجد خمسة مشاركين في مسابقة لصيد الأسماك أنفسهم في الماء بعد غرق قاربهم على بُعد نحو 40 ميلًا من سواحل ميسيسيبي. وفي غياب تغطية شبكات الهاتف المحمول، أدى تفعيل منارة تحديد موقع شخصية إلى بدء عملية إنقاذهم.

تتيح الرواية التي نشرتها وكالة ناسا في 10 سبتمبر 2026 فهم سلسلة الاستجابة التقنية. ترسل منارة مسجّلة إشارة استغاثة على التردد المخصص لها، البالغ 406 ميغاهرتز. وتستقبل أقمار صناعية مجهّزة للعمل ضمن نظام SARSAT هذه الإشارة وتنقل بيانات الموقع إلى محطة أرضية. ثم ينبّه مركز مراقبة الهيئات المعنية بتنسيق عمليات الإنقاذ.

في هذه الحالة تحديدًا، أنقذ خفر السواحل الأمريكي الأشخاص الخمسة بعد أن أمضوا أكثر من أربع ساعات في الماء. ولم يكن الهاتف الموجود على متن القارب قادرًا على إجراء مكالمة لعدم توافر تغطية شبكة الهاتف المحمول.

يعمل نظام SARSAT في الولايات المتحدة منذ عام 1982، وعلى الصعيد الدولي منذ عام 1985. وتشير ناسا إلى أن 62 قمرًا صناعيًا قيد التشغيل، وأن 45 دولة تسهم في المنظومة، وأن أكثر من 63,000 حياة أُنقذت. وهذا الرقم الأخير هو الحصيلة التي أعلنتها الوكالة، وليس حصيلة تحققت منها TAMUSNI بصورة مستقلة.

الدرس العملي بسيط، فالهاتف لا يغني عن منارة استغاثة ملائمة عند الابتعاد عن نطاق تغطية الشبكات الأرضية. كما أن المنارة لا تغني عن سترات النجاة، والاستعداد، وتسجيل المعدات، ووضع خطة للسلامة.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='ar' AND body='في عام 2024، وجد خمسة مشاركين في مسابقة لصيد الأسماك أنفسهم في الماء بعد غرق قاربهم على بُعد نحو 40 ميلًا من سواحل ميسيسيبي. وفي غياب تغطية شبكات الهاتف المحمول، أدى تفعيل منارة تحديد موقع شخصية إلى بدء عملية إنقاذهم.

تتيح الرواية التي نشرتها وكالة ناسا في 10 سبتمبر 2026 فهم سلسلة الاستجابة التقنية. ترسل منارة مسجّلة إشارة استغاثة على التردد المخصص لها، البالغ 406 ميغاهرتز. وتستقبل أقمار صناعية مجهّزة للعمل ضمن نظام SARSAT هذه الإشارة وتنقل بيانات الموقع إلى محطة أرضية. ثم ينبّه مركز مراقبة الهيئات المعنية بتنسيق عمليات الإنقاذ.

في هذه الحالة تحديدًا، أنقذ خفر السواحل الأمريكي الأشخاص الخمسة بعد أن أمضوا أكثر من أربع ساعات في الماء. ولم يكن الهاتف الموجود على متن القارب قادرًا على إجراء مكالمة لعدم توافر تغطية شبكة الهاتف المحمول.

يعمل نظام SARSAT في الولايات المتحدة منذ عام 1982، وعلى الصعيد الدولي منذ عام 1985. وتشير ناسا إلى أن 62 قمرًا صناعيًا قيد التشغيل، وأن 45 دولة تسهم في المنظومة، وأن أكثر من 63,000 حياة أُنقذت. وهذا الرقم الأخير هو الحصيلة التي أعلنتها الوكالة، ولم تتحقق TAMUSNI منه بصورة مستقلة.

الدرس العملي بسيط، فالهاتف لا يغني عن منارة استغاثة ملائمة عند الابتعاد عن نطاق تغطية الشبكات الأرضية. كما أن المنارة لا تغني عن سترات النجاة، والاستعداد، وتسجيل المعدات، ووضع خطة للسلامة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-sarsat-rescue-2026-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-sarsat-rescue-2026' AND locale='en';
UPDATE content_translations SET body='In 2024, five participants in a fishing competition found themselves in the water after their boat sank, about 40 miles from the Mississippi coast.

Without a mobile network, activating a personal locator beacon triggered their rescue.

The account published by NASA on September 10, 2026 explains the technical chain.

A registered beacon emits a distress signal on the dedicated 406 MHz frequency.

Satellites equipped for the SARSAT system receive this signal and transmit the position to a ground station.

A control center then alerts the rescue coordination agencies.

In this particular case, the five people were rescued by the U.S. Coast Guard after more than four hours in the water.

The phone on board could not make a call due to lack of cellular coverage.

SARSAT has operated in the United States since 1982 and internationally since 1985.

NASA states that 62 satellites are operational, that 45 countries contribute to the system, and that more than 63,000 lives have been saved.

This last figure is the total reported by the agency; it is not a count independently verified by TAMUSNI.

The practical lesson is simple: a phone does not replace an appropriate distress beacon when one is away from terrestrial networks.

A beacon does not replace life jackets, preparation, equipment registration, or a safety plan either.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='en' AND body='In 2024, five participants in a fishing competition found themselves in the water after their boat sank, about 40 miles from the Mississippi coast.

Without a mobile network, activating a personal locator beacon triggered their rescue.

The account published by NASA on September 10, 2026 explains the technical chain.

A registered beacon emits a distress signal on the dedicated 406 MHz frequency.

Satellites equipped for the SARSAT system receive this signal and transmit the position to a ground station.

A control center then alerts the rescue coordination agencies.

In this particular case, the five people were rescued by the U.S. Coast Guard after more than four hours in the water.

The phone on board could not call due to lack of cellular coverage.

SARSAT has operated in the United States since 1982 and internationally since 1985.

NASA states that 62 satellites are operational, that 45 countries contribute to the system, and that more than 63,000 lives have been saved.

This last figure is the figure communicated by the agency; it is not an independently verified count by TAMUSNI.

The practical lesson is simple: a phone does not replace an appropriate distress beacon when one is away from terrestrial networks.

A beacon does not replace the vests, the preparation, the equipment registration, and a safety plan either.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-sarsat-rescue-2026-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-sarsat-rescue-2026' AND locale='es';
UPDATE content_translations_extra SET excerpt='El rescate de cinco personas frente a la costa de Misisipi ilustra la cadena SARSAT: una baliza de socorro, satélites, una estación terrestre y luego los servicios de rescate.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='es' AND excerpt='El rescate de cinco personas al largo del Mississippi ilustra la cadena SARSAT: una baliza de socorro, satélites, una estación terrestre y luego los servicios de rescate.';
UPDATE content_translations_extra SET body='En 2024, cinco participantes de una competición de pesca se encontraron en el agua después del naufragio de su barco, a aproximadamente 40 millas de las costas del Mississippi.

Sin cobertura móvil, la activación de una baliza de localización personal activó la intervención de los servicios de rescate.

El relato publicado por la NASA el 10 de septiembre de 2026 permite comprender la cadena técnica.

Una baliza registrada emite una señal de socorro en la frecuencia dedicada de 406 MHz.

Satélites equipados para el sistema SARSAT reciben esta señal y transmiten la posición a una estación terrestre.

Un centro de control alerta luego a los organismos de coordinación de rescate.

En este caso concreto, las cinco personas fueron rescatadas por los guardacostas estadounidenses después de más de cuatro horas en el agua.

El teléfono que había a bordo no podía realizar llamadas por falta de cobertura celular.

SARSAT funciona en Estados Unidos desde 1982 y en un marco internacional desde 1985.

La NASA indica que 62 satélites están operativos, que 45 países contribuyen al sistema y que más de 63 000 vidas han sido salvadas.

Este último número es el balance comunicado por la agencia; no es un recuento verificado de forma independiente por TAMUSNI.

La lección práctica es simple: un teléfono no reemplaza una baliza de socorro adecuada cuando nos alejamos de las redes terrestres.

Una baliza tampoco reemplaza los chalecos, la preparación, el registro del material y un plan de seguridad.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='es' AND body='En 2024, cinco participantes de una competición de pesca se encontraron en el agua después del naufragio de su barco, a aproximadamente 40 millas de las costas del Mississippi.

Sin cobertura móvil, la activación de una baliza de localización personal desencadenó su atención por parte de los servicios de rescate.

El relato publicado por la NASA el 10 de septiembre de 2026 permite comprender la cadena técnica.

Una baliza registrada emite una señal de socorro en la frecuencia dedicada de 406 MHz.

Satélites equipados para el sistema SARSAT reciben esta señal y transmiten la posición a una estación terrestre.

Un centro de control alerta luego a los organismos de coordinación de rescate.

En este caso concreto, las cinco personas fueron rescatadas por los guardacostas estadounidenses después de más de cuatro horas en el agua.

El teléfono presente a bordo no podía llamar por falta de cobertura celular.

SARSAT funciona en Estados Unidos desde 1982 y en un marco internacional desde 1985.

La NASA indica que 62 satélites están operativos, que 45 países contribuyen al sistema y que más de 63 000 vidas han sido salvadas.

Este último número es el balance comunicado por la agencia; no es un recuento verificado de forma independiente por TAMUSNI.

La lección práctica es simple: un teléfono no reemplaza una baliza de socorro adecuada cuando nos alejamos de las redes terrestres.

Una baliza tampoco reemplaza los chalecos, la preparación, el registro del material y un plan de seguridad.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-sarsat-rescue-2026-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-sarsat-rescue-2026' AND locale='pt';
UPDATE content_translations_extra SET title='ANÁLISE — Por que as balizas via satélite permanecem vitais fora da cobertura móvel',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='pt' AND title='ANÁLISE — Por que as balizas satélite permanecem vitais fora da cobertura móvel';
UPDATE content_translations_extra SET excerpt='O resgate de cinco pessoas ao largo da costa do Mississippi ilustra a cadeia SARSAT: uma baliza de socorro, satélites, uma estação terrestre e, em seguida, os socorristas.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='pt' AND excerpt='O resgate de cinco pessoas no alto do Mississippi ilustra a cadeia SARSAT: uma baliza de socorro, satélites, uma estação terrestre e, em seguida, os socorristas.';
UPDATE content_translations_extra SET body='Em 2024, cinco participantes de uma competição de pesca ficaram na água após o naufrágio de seu barco, a cerca de 40 milhas das costas do Mississippi.

Sem rede móvel, a ativação de uma baliza de localização pessoal desencadeou o seu resgate pelos serviços de emergência.

O relato publicado pela NASA em 10 de setembro de 2026 permite compreender a cadeia técnica.

Uma baliza registrada emite um sinal de socorro na frequência dedicada de 406 MHz.

Satélites equipados para o sistema SARSAT recebem esse sinal e transmitem a posição para uma estação terrestre.

Um centro de controle alerta então os organismos de coordenação de socorro.

Neste caso específico, as cinco pessoas foram resgatadas pelos guarda-costas americanos após mais de quatro horas na água.

O telefone a bordo não podia fazer chamadas por falta de cobertura celular.

SARSAT funciona nos Estados Unidos desde 1982 e em âmbito internacional desde 1985.

A NASA indica que 62 satélites estão operacionais, que 45 países contribuem para o sistema e que mais de 63 000 vidas foram salvas.

Esse último número é o balanço comunicado pela agência; não se trata de um total verificado independentemente pela TAMUSNI.

A lição prática é simples: um telefone não substitui uma baliza de socorro adequada quando se está longe das redes terrestres.

Uma baliza também não substitui os coletes salva-vidas, a preparação, o registro do equipamento e um plano de segurança.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-sarsat-rescue-2026' AND locale='pt' AND body='Em 2024, cinco participantes de uma competição de pesca ficaram à beira do mar após o naufrágio de seu barco, a cerca de 40 milhas das costas do Mississippi.

Sem rede móvel, a ativação de um transponder de localização pessoal desencadeou a sua assistência pelos serviços de emergência.

O relato publicado pela NASA em 10 de setembro de 2026 permite compreender a cadeia técnica.

Um transponder registrado emite um sinal de socorro na frequência dedicada de 406 MHz.

Satélites equipados para o sistema SARSAT recebem esse sinal e transmitem a posição para uma estação terrestre.

Um centro de controle alerta então os organismos de coordenação de socorro.

Neste caso específico, as cinco pessoas foram resgatadas pelos guarda-costas americanos após mais de quatro horas na água.

O telefone presente a bordo não podia ligar por falta de cobertura celular.

SARSAT funciona nos Estados Unidos desde 1982 e em âmbito internacional desde 1985.

A NASA indica que 62 satélites estão operacionais, que 45 países contribuem para o sistema e que mais de 63 000 vidas foram salvas.

Esse último número é o balanço comunicado pela agência; não se trata de um total verificado independentemente pela TAMUSNI.

A lição prática é simples: um telefone não substitui um transponder de socorro adequado quando se está longe das redes terrestres.

Uma baliza não substitui também os coletes, a preparação, o registro do equipamento e um plano de segurança.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-cern-hilumi-2026-09-17-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-cern-hilumi-2026-09-17' AND locale='ar';
UPDATE content_translations SET summary='بدأ «سيرن» مرحلة مادية من أعمال فترة التوقف الطويلة الثالثة لمصادم الهادرونات الكبير (LHC)، استعدادًا لمعداته المستقبلية ذات السطوعية العالية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-cern-hilumi-2026-09-17' AND locale='ar' AND summary='بدأ «سيرن» مرحلة مادية من أعمال فترة التوقف الطويلة الثالثة لمصادم الهادرونات الكبير (LHC)، استعدادًا لمعداته المستقبلية ذات اللمعانية العالية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-cern-hilumi-2026-09-17-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-cern-hilumi-2026-09-17' AND locale='es';
UPDATE content_translations_extra SET body='El CERN anunció el 17 de septiembre el inicio de la desconexión de los imanes de enfoque situados a ambos lados de los experimentos ATLAS y CMS. Estos conjuntos, llamados tripletes internos, sirven para estrechar los haces antes de sus colisiones en los detectores.

Esta operación se lleva a cabo durante la tercera parada larga del LHC. Prepara el reemplazo de secciones del acelerador por componentes destinados al High-Luminosity LHC, el programa de mejora que busca aumentar el número de colisiones explotables por los experimentos.

El comunicado describe el inicio de los trabajos de desmontaje y no la puesta en servicio del HiLumi LHC. El calendario detallado de las fases siguientes dependerá del avance de los trabajos durante este período de parada y en las instalaciones asociadas.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-cern-hilumi-2026-09-17' AND locale='es' AND body='El CERN anunció el 17 de septiembre el inicio de la desconexión de los imanes de enfoque situados de un lado y del otro de las experiencias ATLAS y CMS. Estos conjuntos, llamados tríos internos, sirven para estrechar los haces antes de sus colisiones en los detectores.

Esta operación se lleva a cabo durante la tercera parada larga del LHC. Prepara el reemplazo de secciones del acelerador por componentes destinados al High-Luminosity LHC, el programa de mejora que busca aumentar el número de colisiones explotables por las experiencias.

El comunicado describe el inicio de los trabajos de desmontaje y no la puesta en servicio del HiLumi LHC. El calendario detallado de las fases siguientes dependerá del avance de este período de parada y de las instalaciones asociadas.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3268c898-2dc1-49d8-a0fa-e51f3343cb82-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='ar';
UPDATE content_translations SET body='منذ اليوم، يتوفر نموذج الصورة Nano Banana 3 من Google في بحث Google. تم تصميم هذا النموذج لتوفير دقة أكبر وتحكم متزايد في تحرير الصور. كما يجلب تحسينات كبيرة من حيث تتبع التعليمات، وتناسق الأحرف، ومعرفة العالم الحقيقي، بالإضافة إلى دعم الخلفيات الشفافة. للبدء، يكفي أن تطلب من البحث إنشاء صورة. يمكنك أيضًا الضغط على قائمة علامة الزائد (+) في صندوق البحث (أو في وضع الذكاء الاصطناعي) لتحميل صورة وإجراء تعديلات، أو اختيار خيار إنشاء في Google Lens.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='ar' AND body='منذ اليوم، يتوفر نموذج الصورة Nano Banana 3 من Google في بحث Google. تم تصميم هذا النموذج لتوفير دقة أكبر وتحكم متزايد في تحرير الصور. كما يجلب تحسينات كبيرة من حيث تتبع التعليمات، وتناسق الأحرف، ومعرفة العالم الحقيقي، بالإضافة إلى دعم الخلفيات الشفافة. للبدء، يكفي أن تطلب من البحث إنشاء صورة. يمكنك أيضًا كتابة زر الماوس الزائد (+) في صندوق البحث (أو في وضع الذكاء الاصطناعي) لتحميل صورة وإجراء تعديلات، أو اختيار خيار إنشاء في Google Lens.';
UPDATE content_translations SET summary='نانو بانانا 3 هو نموذج الصورة الجديد من جوجل، الذي يوفر دقة وتحكم أكبر في تحرير الصور',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='ar' AND summary='نانو بانانا 3 هو نموذج الصورة الجديد من جوجل، الذي يوفر دقة وسيطرة متزايدة لتنقيح الصور';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3268c898-2dc1-49d8-a0fa-e51f3343cb82-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='es';
UPDATE content_translations_extra SET body='Desde hoy, el modelo de imagen Nano Banana 3 de Google está disponible en la búsqueda de Google. Este modelo ha sido diseñado para ofrecer una mayor precisión y un mayor control para la edición de imágenes. También aporta mejoras significativas en términos de seguimiento de instrucciones, consistencia de los personajes y conocimiento del mundo real, así como el soporte de fondos transparentes. Para comenzar, basta con pedir a la búsqueda que cree una imagen. También puedes pulsar el menú más (+) en el cuadro de búsqueda (o en el modo IA) para subir una imagen y hacer cambios, o seleccionar la opción Crear en Google Lens.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='es' AND body='Desde hoy, el modelo de imagen Nano Banana 3 de Google está disponible en la búsqueda de Google. Este modelo ha sido diseñado para ofrecer una mayor precisión y un mayor control para la edición de imágenes. También aporta mejoras significativas en términos de seguimiento de instrucciones, coherencia de caracteres y conocimiento del mundo real, así como el soporte de fondos transparentes. Para comenzar, basta con pedir a la búsqueda que cree una imagen. También puedes pulsar el menú más (+) en el cuadro de búsqueda (o en el modo IA) para subir una imagen y hacer cambios, o seleccionar la opción Crear en Google Lens.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3268c898-2dc1-49d8-a0fa-e51f3343cb82-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='pt';
UPDATE content_translations_extra SET body='A partir de hoje, o modelo de imagem Nano Banana 3 do Google está disponível na pesquisa Google. Este modelo foi projetado para oferecer maior precisão e controle aprimorado para edição de imagens. Ele também traz melhorias significativas em termos de acompanhamento de instruções, consistência dos personagens e conhecimento do mundo real, além do suporte a fundos transparentes. Para começar, basta pedir à pesquisa para criar uma imagem. Você também pode tocar no menu de adição (+) na caixa de pesquisa (ou no modo IA) para fazer upload de uma imagem e fazer alterações, ou selecionar a opção Criar no Google Lens.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='pt' AND body='A partir de hoje, o modelo de imagem Nano Banana 3 do Google está disponível na pesquisa Google. Este modelo foi projetado para oferecer maior precisão e controle aprimorado para edição de imagens. Ele também traz melhorias significativas em termos de acompanhamento de instruções, consistência de caracteres e conhecimento do mundo real, além do suporte a fundos transparentes. Para começar, basta pedir à pesquisa para criar uma imagem. Você também pode digitar o menu mais (+) na caixa de pesquisa (ou no modo IA) para fazer upload de uma imagem e fazer alterações, ou selecionar a opção Criar no Google Lens.';
UPDATE content_translations_extra SET summary='Nano Banana 3 é o novo modelo de imagem do Google, que oferece maior precisão e controle para a edição de imagens',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3268c898-2dc1-49d8-a0fa-e51f3343cb82' AND locale='pt' AND summary='Nano Banana 3 é o novo modelo de imagem do Google, que oferece uma precisão e controle aumentados para a edição de imagens';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-content-debris-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='content-debris' AND locale='es';
UPDATE content_translations_extra SET body='## Un riesgo que se desarrolla durante toda la misión

Los desechos orbitales no provienen solo de los satélites que llegan al final de su vida. Pueden generarse durante el despliegue, por una ruptura, una explosión accidental o una colisión. Por eso, los requisitos de la NASA abordan el problema desde el diseño, antes de que la nave salga del suelo.

## Cuatro cuestiones técnicas que abordar

La norma NASA-STD-8719.14 exige, entre otras cosas, evaluar la generación de desechos durante las operaciones normales, el riesgo de colisión con los objetos ya presentes en el entorno, las consecuencias de una reentrada y el destino del sistema después de la misión. Los análisis también deben tener en cuenta las etapas del lanzador cuando corresponda.

## El fin de una misión no siempre se reduce a una simple desorbitación

Según la órbita, la masa y la misión, la solución puede ser una reentrada controlada, una órbita de desecho o otra trayectoria compatible con la seguridad. La elección adecuada depende de restricciones físicas y operativas. Debe ir acompañada de una estimación de la duración de la vida orbital y de los riesgos asociados.

## Herramientas para hacer que la evaluación sea verificable

La NASA pone a disposición un software de evaluación de desechos, el Debris Assessment Software. Su papel no es garantizar por sí solo la fiabilidad de una misión: ayuda a los equipos a analizar los requisitos relacionados con los desechos, la vulnerabilidad, la duración posterior a la misión y la seguridad del reingreso.

## Por qué el tema va más allá de las agencias espaciales

Las prácticas de limitación también conciernen a los operadores comerciales y a los reguladores. A medida que aumenta el número de objetos en órbita, las decisiones de diseño tomadas para una misión pueden afectar a la seguridad de las misiones siguientes. Prever el final de la misión desde el principio es, por lo tanto, tanto una medida de seguridad colectiva como una obligación del programa.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='content-debris' AND locale='es' AND body='## Un riesgo construido sobre toda la duración de una misión

Los desechos orbitales no provienen solo de los satélites que llegan al final de su vida. Pueden generarse durante el despliegue, por una ruptura, una explosión accidental o una colisión. Por eso, los requisitos de la NASA abordan el problema desde el diseño, antes de que la nave salga del suelo.

## Cuatro preguntas técnicas a tratar

La norma NASA-STD-8719.14 exige, entre otras cosas, evaluar la generación de desechos durante las operaciones normales, el riesgo de colisión con el entorno existente, las consecuencias de una reentrada y el destino del sistema después de la misión. Los análisis también deben tener en cuenta las etapas del lanzador cuando sea aplicable.

## Un fin de misión no siempre es una simple desorbita

Según la órbita, la masa y la misión, la solución puede ser una reentrada controlada, una órbita de desecho o una otra trayectoria compatible con la seguridad. La buena elección depende de restricciones físicas y operativas. Debe ir acompañada de una estimación de la duración de la vida orbital y de los riesgos asociados.

## Herramientas para hacer que la evaluación sea verificable

La NASA pone a disposición un software de evaluación de desechos, el Debris Assessment Software. Su papel no es garantizar por sí solo la fiabilidad de una misión: ayuda a los equipos a analizar los requisitos relacionados con los desechos, la vulnerabilidad, la duración post-misión y la seguridad de reingreso.

## Por qué el tema va más allá de las agencias espaciales

Las prácticas de limitación también conciernen a los operadores comerciales y a los reguladores. A medida que aumenta el número de objetos en órbita, las decisiones de diseño tomadas para una misión pueden afectar la seguridad de las misiones siguientes. Prever el final de la misión desde el principio es, por lo tanto, una medida de seguridad colectiva, tanto como una obligación de programa.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-content-debris-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='content-debris' AND locale='pt';
UPDATE content_translations_extra SET body='## Um risco que se constrói ao longo de toda a missão

Os detritos orbitais não provêm apenas de satélites que chegaram ao fim da vida útil. Podem ser gerados durante a implantação, por uma ruptura, uma explosão acidental ou uma colisão. É por isso que os requisitos da NASA abordam o problema desde a concepção, antes de a nave deixar o solo.

## Quatro questões técnicas a tratar

A norma NASA-STD-8719.14 exige, entre outros pontos, a avaliação da geração de detritos durante as operações normais, do risco de colisão com os objetos já presentes no ambiente orbital, das consequências de uma reentrada e do destino do sistema após a missão. As análises também devem levar em conta os estágios do veículo lançador, quando aplicável.

## O fim da missão nem sempre se resume a uma simples desorbitação

Dependendo da órbita, da massa e da missão, a solução pode ser uma reentrada controlada, uma órbita de descarte ou outra trajetória compatível com a segurança. A escolha adequada depende das restrições físicas e operacionais. Ela deve ser acompanhada de uma estimativa da vida útil orbital e dos riscos associados.

## Ferramentas para tornar a avaliação verificável

A NASA disponibiliza um software de avaliação de detritos, o Debris Assessment Software. Seu papel não é garantir, por si só, a confiabilidade de uma missão. Ele ajuda as equipes a analisar os requisitos relativos aos detritos, à vulnerabilidade, à duração pós-missão e à segurança da reentrada.

## Por que o tema vai além das agências espaciais

As práticas de mitigação também dizem respeito aos operadores comerciais e aos órgãos reguladores. À medida que aumenta o número de objetos em órbita, as decisões de projeto tomadas para uma missão podem afetar a segurança das missões seguintes. Planejar o fim da missão desde o início é, portanto, uma medida de segurança coletiva tanto quanto uma obrigação do programa.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='content-debris' AND locale='pt' AND body='## Um risco que se constrói ao longo de toda a missão

Os detritos orbitais não provêm apenas de satélites que chegaram ao fim da vida útil. Podem ser gerados durante a implantação, por uma ruptura, uma explosão acidental ou uma colisão. É por isso que os requisitos da NASA abordam o problema desde a concepção, antes de a nave deixar o solo.

## Quatro questões técnicas a tratar

A norma NASA-STD-8719.14 exige, entre outros pontos, a avaliação da geração de detritos durante as operações normais, do risco de colisão com os objetos já presentes no ambiente orbital, das consequências de uma reentrada e do destino do sistema após a missão. As análises também devem levar em conta os estágios do veículo lançador, quando aplicável.

## O fim da missão nem sempre se resume a uma simples desorbitação

Dependendo da órbita, da massa e da missão, a solução pode ser uma reentrada controlada, uma órbita de descarte ou outra trajetória compatível com a segurança. A escolha adequada depende de restrições físicas e operacionais. Ela deve ser acompanhada de uma estimativa da vida útil orbital e dos riscos associados.

## Ferramentas para tornar a avaliação verificável

A NASA disponibiliza um software de avaliação de detritos, o Debris Assessment Software. Seu papel não é garantir, por si só, a confiabilidade de uma missão. Ele ajuda as equipes a analisar os requisitos relativos aos detritos, à vulnerabilidade, à duração pós-missão e à segurança da reentrada.

## Por que o tema vai além das agências espaciais

As práticas de mitigação também dizem respeito aos operadores comerciais e aos órgãos reguladores. À medida que aumenta o número de objetos em órbita, as decisões de projeto tomadas para uma missão podem afetar a segurança das missões seguintes. Planejar o fim da missão desde o início é, portanto, uma medida de segurança coletiva tanto quanto uma obrigação do programa.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-enisa-2026-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-enisa-2026' AND locale='es';
UPDATE content_translations_extra SET body='La Agencia de la Unión Europea para la ciberseguridad publicó el 22 de septiembre su panorama 2026. El análisis se centra en incidentes y eventos observados entre el 1 de enero y el 31 de diciembre de 2025: la fecha del informe y el período estudiado no deben confundirse. Según la ENISA, el ransomware sigue siendo el tipo de incidente con el mayor impacto a corto plazo. La agencia también destaca el peso de las campañas de denegación de servicio llevadas a cabo por grupos hacktivistas en un contexto geopolítico tenso. Entre las organizaciones objetivo registradas, el 73 % pertenece a las categorías de entidades esenciales o importantes definidas por NIS2. La administración pública representa el 32 % de los casos, seguida de los servicios a las empresas y los transportes, cada uno con un 8 %, luego la industria manufacturera con un 7 % y las finanzas con un 6 %. El informe insiste en las dependencias entre proveedores, servicios en la nube, software e infraestructuras. Una compromisión no se limita necesariamente a su punto de entrada: puede propagarse a través de una cadena de servicios y perturbar a actores que no están directamente afectados. Estos datos describen el corpus analizado por la ENISA; no miden la totalidad de los ataques cometidos en Europa.

Sin embargo, proporcionan una señal operativa: mapear las dependencias y preparar la continuidad del negocio se vuelve tan importante como proteger el perímetro interno.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-enisa-2026' AND locale='es' AND body='La Agencia de la Unión Europea para la ciberseguridad publicó el 22 de septiembre su panorama 2026. El análisis se centra en incidentes y eventos observados entre el 1 de enero y el 31 de diciembre de 2025: la fecha del informe y el período estudiado no deben confundirse. Según la ENISA, el ransomware sigue siendo el tipo de incidente con el mayor impacto a corto plazo. La agencia también destaca el peso de las campañas de denegación de servicio llevadas a cabo por grupos hacktivistas en un contexto geopolítico tenso. Entre las organizaciones objetivo registradas, el 73 % pertenece a las categorías de entidades esenciales o importantes definidas por NIS2. La administración pública representa el 32 % de los casos, seguida de los servicios a las empresas y los transportes, cada uno con un 8 %, luego la industria manufacturera con un 7 % y las finanzas con un 6 %. El informe insiste en las dependencias entre proveedores, servicios en la nube, software e infraestructuras. Una compromisión no se limita necesariamente a su punto de entrada: puede propagarse en una cadena de servicios y perturbar a actores que no están directamente afectados. Estos datos describen el corpus analizado por la ENISA; no miden la totalidad de los ataques cometidos en Europa.

Sin embargo, proporcionan una señal operativa: mapear las dependencias y preparar la continuidad del negocio se vuelve tan importante como proteger el perímetro interno.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-enisa-2026-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-enisa-2026' AND locale='pt';
UPDATE content_translations_extra SET body='A Agência da União Europeia para a cibersegurança publicou em 22 de setembro o seu panorama 2026. A análise abrange incidentes e eventos observados entre 1º de janeiro e 31 de dezembro de 2025: a data do relatório e o período estudado não devem, portanto, ser confundidos.

Segundo a ENISA, o ransomware continua sendo o tipo de incidente com o maior impacto a curto prazo. A agência também destaca o peso das campanhas de negação de serviço conduzidas por grupos hacktivistas em um contexto geopolítico tenso.

Dentre as organizações alvo registradas, 73 % pertencem às categorias de entidades essenciais ou importantes definidas pela NIS2. A administração pública representa 32 % dos casos, à frente dos serviços às empresas e dos transportes, cada um com 8 %, depois a indústria manufatureira com 7 % e o setor financeiro com 6 %.

O relatório enfatiza as dependências entre fornecedores, serviços em nuvem, softwares e infraestruturas. Um comprometimento não permanece necessariamente limitado ao seu ponto de entrada: pode se propagar em uma cadeia de serviços e perturbar atores que não são diretamente visados.

Estes números descrevem o corpus analisado pela ENISA; eles não medem a totalidade dos ataques cometidos na Europa. No entanto, eles fornecem um sinal operacional: mapear as dependências e preparar a continuidade das atividades torna-se tão importante quanto proteger o perímetro interno.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-enisa-2026' AND locale='pt' AND body='A Agência da União Europeia para a cibersegurança publicou em 22 de setembro o seu panorama 2026. A análise abrange incidentes e eventos observados entre 1º de janeiro e 31 de dezembro de 2025: a data do relatório e o período estudado não devem, portanto, ser confundidos.

Segundo a ENISA, o ransomware continua sendo o tipo de incidente com o maior impacto a curto prazo. A agência também destaca o peso das campanhas de negação de serviço conduzidas por grupos hacktivistas em um contexto geopolítico tenso.

Dentre as organizações alvo registradas, 73 % pertencem às categorias de entidades essenciais ou importantes definidas pela NIS2. A administração pública representa 32 % dos casos, à frente dos serviços às empresas e dos transportes, cada um com 8 %, depois a indústria manufatureira com 7 % e a finança com 6 %.

O relatório enfatiza as dependências entre fornecedores, serviços em nuvem, softwares e infraestruturas. Um comprometimento não permanece necessariamente limitado ao seu ponto de entrada: pode se propagar em uma cadeia de serviços e perturbar atores que não são diretamente visados.

Estes números descrevem o corpus analisado pela ENISA; eles não medem a totalidade dos ataques cometidos na Europa. No entanto, eles fornecem um sinal operacional: mapear as dependências e preparar a continuidade de atividade torna-se tão importante quanto proteger o perímetro interno.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-editorial-esa-casas-2026-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='editorial-esa-casas-2026' AND locale='en';
UPDATE content_translations SET body='## A network problem before an artificial-intelligence problem

Future satellite networks will have to route data among platforms, terminals and ground stations under changing conditions. When a link is unavailable or a workload rises, the network must choose another path without losing security and timing constraints. That coordination problem is what the European Space Agency’s CASAS project intends to explore.

## An initial phase, not a deployed constellation

ESA is working with the German company NeuralAgent on the first phase of the Cognitive Artificial Intelligence-Swarm Satellites programme. The stated aim is to produce a space digital twin able to demonstrate signal-routing optimisation in possible future European optical communication networks in space.

## What a digital twin means here

The demonstrator is meant to reproduce, in simulation, the behaviour of platforms, terminals and distributed processors. It makes it possible to test routing rules and computing loads before putting them on real systems. Simulation results are not yet validation in orbit, but they can reduce architecture risks.

## Promises that need boundaries

The expression satellite swarm suggests general autonomy. ESA’s announcement, however, describes a gradual roadmap: coordination of independently developed systems, shared computing and technology demonstrations. Cybersecurity, ground control, compatibility among operators and resilience remain decisive questions.

## Why this project is worth following

Space communications are becoming critical infrastructure for observation, navigation and connectivity services. CASAS is interesting because it treats AI as a way to optimise a distributed system, rather than as an abstract promise of autonomy.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='editorial-esa-casas-2026' AND locale='en' AND body='## A network problem before an artificial-intelligence problem

Future satellite networks will have to route data among platforms, terminals and ground stations under changing conditions. When a link is unavailable or a workload rises, the network must choose another path without losing security and timing constraints. That coordination problem is what the European Space Agency’s CASAS project intends to explore.

## An initial phase, not a deployed constellation

ESA is working with the German company NeuralAgent on the first phase of the Cognitive Artificial Intelligence-Swarm Satellites programme. The stated aim is to produce a space digital twin able to demonstrate signal-routing optimisation in possible future European optical-space communication networks.

## What a digital twin means here

The demonstrator is meant to reproduce, in simulation, the behaviour of platforms, terminals and distributed processors. It makes it possible to test routing rules and computing loads before putting them on real systems. Simulation results are not yet validation in orbit, but they can reduce architecture risks.

## Promises that need boundaries

The expression satellite swarm suggests general autonomy. ESA’s announcement, however, describes a gradual roadmap: coordination of independently developed systems, shared computing and technology demonstrations. Cybersecurity, ground control, compatibility among operators and resilience remain decisive questions.

## Why this project is worth following

Space communications are becoming critical infrastructure for observation, navigation and connectivity services. CASAS is interesting because it treats AI as a way to optimise a distributed system, rather than as an abstract promise of autonomy.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-esa-mistral-2026-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-esa-mistral-2026' AND locale='ar';
UPDATE content_translations SET title='وكالة الفضاء الأوروبية (ESA) ومِستْرَال ترغبان في تثبيت ذكاء اصطناعي أوروبي في قلب المهام الفضائية',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-esa-mistral-2026' AND locale='ar' AND title='الوكالة الأوروبية للفضاء (ESA) ومِستْرَال ترغبان في تثبيت ذكاء اصطناعي أوروبي في قلب المهام الفضائية';
UPDATE content_translations SET body='أعلنت وكالة الفضاء الأوروبية ومستريل في 23 سبتمبر 2026 رسالة نية تهدف إلى تعميق تعاونهما في الذكاء الاصطناعي. تم توقيع المستند في باريس في 16 سبتمبر من قبل يوسف أشباخر، المدير العام للوكالة الفضاء الأوروبية، وأرثر مانش، المدير العام لمستريل.

يشمل النطاق المعلن معالجة كميات كبيرة من بيانات مراقبة الأرض، تحليل الهندسة، الوصول إلى المعرفة، وأتمتة المهام المتكررة. تشير وكالة الفضاء الأوروبية إلى أن الأدوات المخطط لها يجب أن تظل في خدمة القرارات التقنية التي يقودها البشر.

السيادة التكنولوجية في مركز البيان. تنص المؤسستان على رغبتهما في دراسة عمليات النشر على بنى تحتية أوروبية، مع متطلبات أمان، ومرونة، وقابلية التتبع، وقابلية التدقيق، وحماية المعلومات الحساسة.

هذا التعاون لا يبدأ من الصفر. تشير ESA إلى Orbit، وهو مساعد آمن مخصص للهندسة، وكذلك EVE، وهو أداة متخصصة في مراقبة الأرض تم تطويرها مع شركاء أوروبيين. ومع ذلك، تحدد رسالة النوايا إطارًا للاستكشاف: لا توفر جدولًا زمنيًا للتنفيذ العام، ولا ميزانية، ولا مقياس للأداء.

المسألة التي يجب متابعتها ستكون بالتالي الانتقال من التجارب إلى الاستخدامات العملية. يجب تقييم الضمانات المعلنة على أنظمة ملموسة، لا سيما عندما تتدخل النماذج في سلسلة قرار علمية أو مهمة.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-esa-mistral-2026' AND locale='ar' AND body='أعلنت الوكالة الفضاء الأوروبية ومستريل في 23 سبتمبر 2026 رسالة نية تهدف إلى تعميق تعاونهما في الذكاء الاصطناعي. تم توقيع المستند في باريس في 16 سبتمبر من قبل يوسف أشباخر، المدير العام للوكالة الفضاء الأوروبية، وأرثر مانش، المدير العام لمستريل.

يشمل النطاق المعلن معالجة كميات كبيرة من بيانات مراقبة الأرض، تحليل الهندسة، الوصول إلى المعرفة، وأتمتة المهام المتكررة. تشير وكالة الفضاء الأوروبية إلى أن الأدوات المخطط لها يجب أن تظل في خدمة القرارات التقنية التي يقودها البشر.

السيادة التكنولوجية في مركز البيان. تنص المؤسستان على رغبتهما في دراسة نشرات على بنى تحتية أوروبية، مع متطلبات أمان، ومرونة، وقابلية التتبع، وقابلية التدقيق، وحماية المعلومات الحساسة.

هذا التعاون لا يبدأ من الصفر. تشير ESA إلى Orbit، وهو مساعد آمن مخصص للهندسة، وكذلك EVE، وهو أداة متخصصة في مراقبة الأرض تم تطويرها مع شركاء أوروبيين. ومع ذلك، تحدد رسالة النوايا إطارًا للاستكشاف: لا توفر جدولًا زمنيًا للتنفيذ العام، ولا ميزانية، ولا مقياس للأداء.

المسألة التي يجب متابعتها ستكون بالتالي الانتقال من التجارب إلى الاستخدامات العملية. يجب تقييم الضمانات المعلنة على أنظمة ملموسة، لا سيما عندما تتدخل النماذج في سلسلة قرار علمية أو مهمة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-esa-mistral-2026-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-esa-mistral-2026' AND locale='es';
UPDATE content_translations_extra SET body='La Agencia Espacial Europea y Mistral anunciaron el 23 de septiembre de 2026 una carta de intención destinada a profundizar su cooperación en inteligencia artificial.

El documento había sido firmado en París el 16 de septiembre por Josef Aschbacher, director general de la ESA, y Arthur Mensch, director general de Mistral.

El alcance anunciado cubre el procesamiento de grandes volúmenes de datos de observación de la Tierra, el análisis de ingeniería, el acceso al conocimiento y la automatización de tareas repetitivas.

La ESA indica que las herramientas previstas deben permanecer al servicio de decisiones técnicas guiadas por humanos.

La soberanía tecnológica está en el centro del comunicado.

Las dos organizaciones dicen querer estudiar despliegues en infraestructuras europeas, con requisitos de seguridad, resiliencia, trazabilidad, auditabilidad y protección de información sensible.

Esta cooperación no parte de cero.

La ESA cita Orbit, un asistente seguro destinado a la ingeniería, así como EVE, una herramienta especializada en la observación de la Tierra desarrollada con socios europeos.

La carta de intención establece sin embargo un marco de exploración: no da ni calendario de despliegue general, ni presupuesto, ni medida de rendimiento.

El punto a seguir será, por tanto, la transición de las experimentaciones a los usos operativos.

Las garantías anunciadas deberán evaluarse en sistemas concretos, especialmente cuando los modelos intervienen en una cadena de decisión científica o de misión espacial.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-esa-mistral-2026' AND locale='es' AND body='La Agencia Espacial Europea y Mistral anunciaron el 23 de septiembre de 2026 una carta de intención destinada a profundizar su cooperación en inteligencia artificial.

El documento había sido firmado en París el 16 de septiembre por Josef Aschbacher, director general de la ESA, y Arthur Mensch, director general de Mistral.

El alcance anunciado cubre el procesamiento de grandes volúmenes de datos de observación de la Tierra, el análisis de ingeniería, el acceso al conocimiento y la automatización de tareas repetitivas.

La ESA indica que las herramientas previstas deben permanecer al servicio de decisiones técnicas guiadas por humanos.

La soberanía tecnológica está en el centro del comunicado.

Las dos organizaciones dicen querer estudiar despliegues en infraestructuras europeas, con requisitos de seguridad, resiliencia, trazabilidad, auditabilidad y protección de información sensible.

Esta cooperación no parte de cero.

La ESA cita Orbit, un asistente seguro destinado a la ingeniería, así como EVE, una herramienta especializada en la observación de la Tierra desarrollada con socios europeos.

La carta de intención establece sin embargo un marco de exploración: no da ni calendario de despliegue general, ni presupuesto, ni medida de rendimiento.

El punto a seguir será, por tanto, la transición de las experimentaciones a los usos operativos.

Las garantías anunciadas deberán evaluarse en sistemas concretos, especialmente cuando los modelos intervienen en una cadena de decisión científica o de misión.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ai-electricity-factcheck-2026-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='ar';
UPDATE content_translations SET body='الحكم: لا. لا تُظهر التوقعات المتاحة أن مراكز البيانات ستستوعب كل الكهرباء العالمية. بل تشير إلى ارتفاع سريع في استهلاكها وتأثيرات محلية محتملة كبيرة على الشبكات.

في تقريرها المنشور في 16 أبريل 2026، تُقدّر الوكالة الدولية للطاقة أن الطلب العالمي على الكهرباء لمراكز البيانات ارتفع بنسبة 17% في عام 2025. أما الطلب على مراكز البيانات المخصصة أساساً للذكاء الاصطناعي فقد ارتفع بنسبة 50% في نفس العام.

سينقل السيناريو المركزي للوكالة الدولية للطاقة استهلاك جميع مراكز البيانات من 485 TWh في 2025 إلى نحو 950 TWh في 2030. سيشكل ذلك نحو 3% من الطلب العالمي على الكهرباء في ذلك التاريخ، وهو بعيد جداً عن الكل.

سيضاعف استهلاك مراكز البيانات الموجهة للذكاء الاصطناعي على مدى الفترة.

لماذا يظل الانطباع بوجود أزمة عالمية؟ لأن المتوسط العالمي يخفي التركز الجغرافي. يمكن لمركز بيانات كبير أن يطلب بسرعة طاقة كبيرة في منطقة حيث تستغرق خطوط جديدة ومحطات وتوصيلات جديدة سنوات لإنشائها. قد تكون الضغوط شديدة في بعض المناطق دون أن يعني أن الذكاء الاصطناعي يستهلك كل الكهرباء على الكوكب.

هذه الأرقام هي توقعات، وليست قياسات مؤكدة لعام 2030.

تشدد الوكالة الدولية للطاقة على عدم اليقين المتعلق بفعالية الشرائح والنماذج، وسرعة تبني الذكاء الاصطناعي، والاستثمارات، والقيود على التوريد. الخلاصة الجيدة هي: حصة عالمية أقلية، نمو سريع جدًا، وتأثيرات محلية يجب مراقبتها.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='ar' AND body='الحكم: لا. لا تُظهر التوقعات المتاحة أن مراكز البيانات ستستوعب كل الكهرباء العالمية. بل تشير إلى ارتفاع سريع في استهلاكها وتأثيرات محلية محتملة كبيرة على الشبكات.

في تقريرها المنشور في 16 أبريل 2026، تُقدّر الوكالة الدولية للطاقة أن الطلب العالمي على الكهرباء لمراكز البيانات ارتفع بنسبة 17% في عام 2025. أما الطلب على مراكز البيانات المخصصة أساساً للذكاء الاصطناعي فقد ارتفع بنسبة 50% في نفس العام.

سينقل السيناريو المركزي للوكالة الدولية للطاقة استهلاك جميع مراكز البيانات من 485 TWh في 2025 إلى نحو 950 TWh في 2030. سيشكل ذلك نحو 3% من الطلب العالمي على الكهرباء في ذلك التاريخ، وهو بعيد جداً عن الكل.

سيضاعف استهلاك مراكز البيانات الموجهة للذكاء الاصطناعي على مدى الفترة.

لماذا يظل الانطباع بوجود أزمة عالمية؟ لأن متوسطاً عالمياً يخفّض تركيز الجغرافيا. يمكن لمركز بيانات كبير أن يطلب بسرعة طاقة كبيرة في منطقة حيث تستغرق خطوط جديدة ومحطات وصلات سنوات للبناء. قد تكون الضغوط شديدة في بعض المناطق دون أن يعني أن الذكاء الاصطناعي يستهلك كل الكهرباء على الكوكب.

هذه الأرقام هي توقعات، وليست قياسات مؤكدة لعام 2030.

يشدد AIE على عدم اليقين المتعلق بفعالية الشرائح والنماذج، وسرعة تبني الذكاء الاصطناعي، والاستثمارات، والقيود على التوريد. الخلاصة الجيدة هي: حصة عالمية أقلية، نمو سريع جدًا، وتأثيرات محلية يجب مراقبتها.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ai-electricity-factcheck-2026-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='en';
UPDATE content_translations SET excerpt='No. The IEA projects about 3% of global electricity demand in 2030. Their growth is nevertheless rapid and can create strong local constraints.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='en' AND excerpt='No. The AIE projects about 3% of global electricity demand in 2030. Their growth is nevertheless rapid and can create strong local constraints.';
UPDATE content_translations SET body='Verdict: no. The available projections do not show that data centers will absorb all the world''s electricity. They do, however, indicate a rapid increase in their consumption and potentially significant local effects on the networks.

In its report published on 16 April 2026, the International Energy Agency estimates that the global electricity demand of data centers increased by 17% in 2025. That of centers mainly devoted to artificial intelligence would have progressed by 50% in the same year.

The IEA''s baseline scenario would raise the consumption of all data centers from 485 TWh in 2025 to about 950 TWh in 2030. This would represent around 3% of the global electricity demand at that date, far from the total.

Consumption of AI-oriented centers would triple over the period.

Why does the impression of a global crisis persist? Because a global average masks geographic concentration. A large data center can quickly demand a lot of power in an area where new lines, plants and connections take years to build. Tensions can therefore be severe in some regions without meaning that AI consumes all the planet''s electricity.

These numbers are projections, not certain measurements of 2030.

The IEA highlights the uncertainties related to the effectiveness of chips and models, the pace of AI adoption, investments, and supply constraints. The good summary is therefore: minority global share, very rapid growth, and local impacts to monitor.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='en' AND body='Verdict: no. The available projections do not show that data centers will absorb all the world''s electricity. They do, however, indicate a rapid increase in their consumption and potentially significant local effects on the networks.

In its report published on 16 April 2026, the International Energy Agency estimates that the global electricity demand of data centers increased by 17% in 2025. That of centers mainly devoted to artificial intelligence would have progressed by 50% in the same year.

The IEA''s baseline scenario would raise the consumption of all data centers from 485 TWh in 2025 to about 950 TWh in 2030. This would represent around 3% of the global electricity demand at that date, far from the total.

Consumption of AI-oriented centers would triple over the period.

Why does the impression of a global crisis persist? Because a global average masks geographic concentration. A large data center can quickly demand a lot of power in an area where new lines, plants and connections take years to build. Tensions can therefore be severe in some regions without meaning that AI consumes all the planet''s electricity.

These numbers are projections, not certain measurements of 2030.

The AIE highlights the uncertainties related to the effectiveness of chips and models, the pace of AI adoption, investments, and supply constraints. The good summary is therefore: minority global share, very rapid growth, and local impacts to monitor.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ai-electricity-factcheck-2026-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='pt';
UPDATE content_translations_extra SET body='Veredicto: não. As projeções disponíveis não mostram que os centros de dados vão absorver toda a eletricidade mundial. Elas indicam, ao contrário, um rápido aumento de seu consumo e efeitos locais potencialmente importantes nas redes.

Em seu relatório publicado em 16 de abril de 2026, a Agência Internacional de Energia estima que a demanda mundial de eletricidade dos centros de dados aumentou 17% em 2025. A demanda dos centros principalmente dedicados à inteligência artificial teria avançado 50% no mesmo ano.

O cenário central da AIE faz o consumo de todos os centros de dados passar de 485 TWh em 2025 para cerca de 950 TWh em 2030. Isso representaria cerca de 3% da demanda mundial de eletricidade nessa data, muito longe do total.

O consumo dos centros orientados para IA triplicaria ao longo do período.

Por que a impressão de uma crise global persiste? Porque uma média mundial mascara a concentração geográfica. Um grande centro de dados pode rapidamente exigir muita potência em uma zona onde novas linhas, centrais e conexões levam anos para serem construídas. As tensões podem, portanto, ser severas em algumas regiões sem significar que a IA consome toda a eletricidade do planeta.

Esses números são projeções, não medições certas de 2030.

AIE destaca as incertezas relacionadas à eficácia dos chips e dos modelos, ao ritmo de adoção da IA, aos investimentos e às restrições de abastecimento. O bom resumo, portanto: participação mundial minoritária, crescimento muito rápido e impactos locais a monitorar.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ai-electricity-factcheck-2026' AND locale='pt' AND body='Veredicto: não. As projeções disponíveis não mostram que os centros de dados vão absorver toda a eletricidade mundial. Elas indicam, ao contrário, um rápido aumento de seu consumo e efeitos locais potencialmente importantes nas redes.

Em seu relatório publicado em 16 de abril de 2026, a Agência Internacional de Energia estima que a demanda mundial de eletricidade dos centros de dados aumentou 17% em 2025. A demanda dos centros principalmente dedicados à inteligência artificial teria avançado 50% no mesmo ano.

O cenário central da AIE faz a consumo de todos os centros de dados passar de 485 TWh em 2025 para cerca de 950 TWh em 2030. Isso representaria cerca de 3% da demanda mundial de eletricidade nessa data, muito longe do total.

O consumo dos centros orientados para IA triplicaria ao longo do período.

Por que a impressão de uma crise global persiste? Porque uma média mundial mascara a concentração geográfica. Um grande centro de dados pode rapidamente exigir muita potência em uma zona onde novas linhas, centrais e conexões levam anos para construir. As tensões podem, portanto, ser severas em algumas regiões sem significar que a IA consome toda a eletricidade do planeta.

Esses números são projeções, não medições certas de 2030.

AIE destaca as incertezas relacionadas à eficácia dos chips e dos modelos, ao ritmo de adoção da IA, aos investimentos e às restrições de abastecimento. O bom resumo, portanto: participação mundial minoritária, crescimento muito rápido e impactos locais a monitorar.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-e0481d07-b6e8-4999-8e22-6fb2af06a954-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='e0481d07-b6e8-4999-8e22-6fb2af06a954' AND locale='ar';
UPDATE content_translations SET body='الشراكة بين Google Gemini و Golden State هي خطوة مهمة في استخدام الذكاء الاصطناعي في الرياضة. سيُستخدم الذكاء الاصطناعي Gemini لتحسين تجربة المشجعين وعمليات الفريق التجارية. سيتمكن المشجعون من الاستمتاع بتجربة لعب أكثر تفاعلية، بينما سيستخدم الفريق الذكاء الاصطناعي لتحسين عملياته التجارية. سيسمح هذا التعاون أيضًا بتطوير ميزات جديدة وتعزيز التفاعل بين المشجعين والفريق. سيتم دمج الذكاء الاصطناعي Gemini في عمليات الفريق، مما سيمكن من الحصول على نتائج أكثر دقة وسرعة.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='e0481d07-b6e8-4999-8e22-6fb2af06a954' AND locale='ar' AND body='الشراكة بين Google Gemini و Golden State هي خطوة مهمة في استخدام الذكاء الاصطناعي في الرياضة. سيُستخدم الذكاء الاصطناعي Gemini لتحسين تجربة المشجعين وعمليات الفريق التجارية. سيتمكن المشجعون من الاستمتاع بتجربة لعب أكثر تفاعلية، بينما سيستخدم الفريق الذكاء الاصطناعي لتحسين عملياته التجارية. ستسمح هذه التعاون أيضًا بتطوير ميزات جديدة وتعزيز التفاعل بين المشجعين والفريق. سيتم دمج الذكاء الاصطناعي Gemini في عمليات الفريق، مما سيمكن الحصول على نتائج أكثر دقة وسرعة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-google-atlas-2026-09-15-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-google-atlas-2026-09-15' AND locale='es';
UPDATE content_translations_extra SET body='## Medir los usos en lugar de prometer descubrimientos

El proyecto AI & Economy ATLAS de Google ofrece datos sobre el uso de sistemas de IA en el trabajo y la investigación. En su apartado dedicado a los científicos, Google describe una encuesta y un análisis de modelos especializados. El resultado más útil no es una promesa de descubrimiento automático, sino que muestra, sobre todo, que las herramientas lingüísticas y los modelos específicos de cada ámbito se utilizan para tareas distintas.

## Herramientas de uso general y especializadas

Los modelos de lenguaje pueden ayudar a redactar, buscar información u organizarla en diversas disciplinas. Los modelos especializados están más asociados a actividades como la salud, las ciencias de la vida, la predicción o la simulación. Esta distinción importa, ya que una elevada adopción de herramientas de uso general no significa que una disciplina haya automatizado sus métodos experimentales.

## El tiempo ahorrado sigue siendo un dato autodeclarado

Los científicos encuestados por Google afirman ahorrar tiempo. Estas respuestas son útiles para comprender las prácticas, pero por sí solas no demuestran un aumento de la calidad científica ni de la reproducibilidad. La validación experimental, el acceso a los equipos y la revisión por pares siguen siendo etapas que no pueden reducirse a una interacción con un modelo.

## Por qué los conjuntos de datos deben leerse con método

ATLAS se basa en datos agregados y desidentificados procedentes de productos de Google, así como en encuestas o estudios asociados. Esto ofrece una visión útil de una parte de los usos, sin proporcionar una imagen exhaustiva de todos los laboratorios ni de todas las regiones. Por tanto, los resultados deben interpretarse dentro del alcance de la recopilación de datos.

## Lo que está en juego para la investigación

El interés de estos trabajos radica en identificar las tareas en las que la IA se está convirtiendo en una herramienta habitual y aquellas en las que sigue limitada por los datos, la verificación o las restricciones materiales. Para las instituciones científicas, la cuestión central va más allá de adoptar una herramienta. Es necesario poder evaluar sus resultados, conservar la trazabilidad de los análisis y proteger los datos utilizados.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-google-atlas-2026-09-15' AND locale='es' AND body='## Medir los usos en lugar de prometer descubrimientos

El proyecto AI & Economy ATLAS de Google ofrece datos sobre el uso de sistemas de IA en el trabajo y la investigación. En su apartado dedicado a los científicos, Google describe una encuesta y un análisis de modelos especializados. El resultado más útil no es una promesa de descubrimiento automático, sino que muestra, sobre todo, que las herramientas lingüísticas y los modelos de dominio se utilizan para tareas distintas.

## Herramientas de uso general y especializadas

Los modelos de lenguaje pueden ayudar a redactar, buscar información u organizarla en diversas disciplinas. Los modelos especializados están más asociados a actividades como la salud, las ciencias de la vida, la predicción o la simulación. Esta distinción importa, ya que una elevada adopción de herramientas de uso general no significa que una disciplina haya automatizado sus métodos experimentales.

## El tiempo ahorrado sigue siendo un dato autodeclarado

Los científicos encuestados por Google afirman ahorrar tiempo. Estas respuestas son útiles para comprender las prácticas, pero por sí solas no demuestran un aumento de la calidad científica ni de la reproducibilidad. La validación experimental, el acceso a los equipos y la revisión por pares siguen siendo etapas que no pueden reducirse a una interacción con un modelo.

## Por qué los conjuntos de datos deben leerse con método

ATLAS se basa en datos agregados y desidentificados procedentes de productos de Google, así como en encuestas o estudios asociados. Esto ofrece una visión útil de una parte de los usos, sin proporcionar una imagen exhaustiva de todos los laboratorios ni de todas las regiones. Por tanto, los resultados deben interpretarse dentro del alcance de la recopilación de datos.

## Lo que está en juego para la investigación

El interés de estos trabajos radica en identificar las tareas en las que la IA se está convirtiendo en una herramienta habitual y aquellas en las que sigue limitada por los datos, la verificación o las restricciones materiales. Para las instituciones científicas, la cuestión central va más allá de adoptar una herramienta. Es necesario poder evaluar sus resultados, conservar la trazabilidad de los análisis y proteger los datos utilizados.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-google-atlas-2026-09-15-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-google-atlas-2026-09-15' AND locale='pt';
UPDATE content_translations_extra SET body='## Medir os usos em vez de prometer descobertas

O projeto AI & Economy ATLAS do Google oferece dados sobre os usos de sistemas de IA no trabalho e na pesquisa. Em sua seção dedicada aos cientistas, o Google descreve uma pesquisa e uma análise de modelos especializados. O resultado mais útil não é uma promessa de descoberta automática: ele mostra sobretudo que as ferramentas de linguagem e os modelos de domínio não são usados para as mesmas tarefas.

## Ferramentas generalistas e especializadas

Os modelos de linguagem podem ajudar a redigir, pesquisar ou organizar informações em diversas disciplinas. Os modelos especializados estão mais associados a atividades como saúde, ciências da vida, previsão ou simulação. Essa distinção importa: uma adoção elevada de ferramentas generalistas não significa que uma disciplina tenha automatizado seus métodos experimentais.

## O tempo economizado continua sendo um dado autodeclarado

Os cientistas entrevistados pelo Google declaram ganhos de tempo. Essas respostas são úteis para compreender as práticas, mas não demonstram por si só um aumento na qualidade científica ou na reprodutibilidade. A validação experimental, o acesso aos equipamentos e a revisão por pares permanecem etapas que não se reduzem a uma interação com um modelo.

## Por que os conjuntos de dados devem ser lidos com método

ATLAS baseia-se em dados agregados e desidentificados provenientes de produtos Google, bem como em pesquisas ou estudos associados. Isso fornece uma visão útil de parte dos usos, não uma fotografia exaustiva de todos os laboratórios nem de todas as regiões. Os resultados, portanto, devem ser interpretados dentro do seu escopo de coleta.

## O que está em jogo para a pesquisa

O interesse desses trabalhos é identificar as tarefas em que a IA se torna uma ferramenta comum e aquelas em que ela permanece limitada pelos dados, pela verificação ou pelas restrições materiais. Para as instituições científicas, a questão central não é apenas adotar uma ferramenta: é preciso ser capaz de avaliar seus resultados, manter a rastreabilidade das análises e proteger os dados utilizados.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-google-atlas-2026-09-15' AND locale='pt' AND body='## Medir os usos em vez de prometer descobertas

O projeto AI & Economy ATLAS do Google oferece dados sobre os usos de sistemas de IA no trabalho e na pesquisa. Em sua seção dedicada aos cientistas, o Google descreve uma pesquisa e uma análise de modelos especializados. O resultado mais útil não é uma promessa de descoberta automática: ele mostra sobretudo que as ferramentas de linguagem e os modelos de domínio não são usados para as mesmas tarefas.

## Ferramentas generalistas e especializadas

Os modelos de linguagem podem ajudar a redigir, pesquisar ou organizar informações em diversas disciplinas. Os modelos especializados estão mais associados a atividades como saúde, ciências da vida, previsão ou simulação. Essa distinção importa: uma adoção elevada de ferramentas generalistas não significa que uma disciplina tenha automatizado seus métodos experimentais.

## O tempo ganho permanece uma informação declarativa

Os cientistas entrevistados pelo Google declaram ganhos de tempo. Essas respostas são interessantes para compreender as práticas, mas não demonstram por si só um aumento na qualidade científica ou na reprodutibilidade. A validação experimental, o acesso aos equipamentos e a revisão por pares permanecem etapas que não se reduzem a uma interação com um modelo.

## Por que os conjuntos de dados devem ser lidos com método

ATLAS baseia-se em dados agregados e desidentificados provenientes de produtos Google, bem como em pesquisas ou estudos associados. Isso fornece uma visão útil de parte dos usos, não uma fotografia exaustiva de todos os laboratórios nem de todas as regiões. Os resultados, portanto, devem ser interpretados dentro do seu escopo de coleta. ## O desafio para a pesquisa

O interesse desses trabalhos é identificar as tarefas em que a IA se torna uma ferramenta comum e aquelas em que ela permanece limitada pelos dados, pela verificação ou pelas restrições de hardware. Para as instituições científicas, a questão central não é apenas adotar uma ferramenta: é preciso ser capaz de avaliar seus resultados, manter a rastreabilidade das análises e proteger os dados utilizados.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3a5df3e9-3e15-4154-b005-56a1de0e2237-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='ar';
UPDATE content_translations SET body='في عام 2021، قرر عدد من الباحثين السابقين في OpenAI مغادرة المنظمة لتأسيس شركتهم الخاصة. وكان طموحهم تطوير ذكاء اصطناعي عالي الأداء، وأكثر موثوقية وقابلية للفهم والتحكم أيضًا. وستُحدث هذه الشركة الأمريكية، التي أُطلق عليها اسم Anthropic، تحولًا تدريجيًا في المشهد التكنولوجي العالمي، لتصبح أحد أبرز منافسي OpenAI.

2021 — تأسيس Anthropic

أسس Anthropic سبعة من العاملين السابقين في OpenAI، من بينهم داريو أمودي، ودانييلا أمودي، وتوم براون، وجاك كلارك، وجاريد كابلان، وسام مك كانديليش، وكريستوفر أولا. وكان داريو أمودي، نائب الرئيس السابق للبحث في OpenAI، قد شارك على وجه الخصوص في تطوير نموذجي GPT-2 وGPT-3. ويشترك المؤسسون في مصدر قلق واحد، فكلما ازدادت أنظمة الذكاء الاصطناعي قوة، أصبح التحكم في طريقة عملها وتداعياتها أكثر صعوبة. واتخذت Anthropic صفة شركة المنفعة العامة (Public Benefit Corporation)، وهي صيغة قانونية أمريكية تتيح الجمع بين نشاط تجاري ومهمة تخدم المصلحة العامة.

2022 — فلسفة جديدة للذكاء الاصطناعي

كرست Anthropic سنواتها الأولى للبحث العلمي، ولا سيما لفهم الآليات الداخلية لعمل الشبكات العصبية. وفي ديسمبر 2022، قدمت الشركة طريقة تُسمى Constitutional AI، أو الذكاء الاصطناعي الدستوري. يقوم هذا النهج على تدريب نظام ذكاء اصطناعي بالاستناد إلى مجموعة من المبادئ الصريحة. ويتعلم النموذج، على وجه الخصوص، فحص بعض إجاباته وتصحيحها. والهدف هو تقليل السلوكيات غير المرغوب فيها وزيادة موثوقية الأنظمة، دون ضمان خلوها التام من الأخطاء. وأصبحت هذه الطريقة أحد أبرز ما يميز Anthropic.

2023 — ظهور Claude

في 14 مارس 2023، قدمت Anthropic رسميًا Claude، مساعدها الحواري القائم على الذكاء الاصطناعي التوليدي. ويشير اسمه إلى كلود شانون، عالم الرياضيات الأمريكي الذي يُعد أحد مؤسسي نظرية المعلومات. ويتيح Claude صياغة النصوص وتحليل الوثائق والإجابة عن الأسئلة ومساعدة المطورين في أعمالهم الحاسوبية. وفي يوليو، قدمت Anthropic نموذج Claude 2، وهو جيل محسّن قادر، على وجه الخصوص، على معالجة الوثائق كبيرة الحجم. وجذبت الشركة أيضًا اهتمام عمالقة التكنولوجيا. فقد أعلنت أمازون عن استثمار قد يصل إلى أربعة مليارات دولار، في حين التزمت غوغل باستثمار ما يصل إلى ملياري دولار. أصبح لدى Anthropic الآن شركاء صناعيون قادرون على تزويدها بالموارد الحاسوبية اللازمة لتطويرها. 2024 — بروز منافس حقيقي في 4 مارس 2024، تكشف Anthropic عن Claude 3، وهي عائلة من النماذج تتمحور حول ثلاثة إصدارات: Haiku وSonnet وOpus. يعطي Haiku الأولوية للسرعة وانخفاض التكاليف. ويسعى Sonnet إلى تحقيق التوازن بين الأداء والكفاءة. أما Opus فمخصص للمهام التي تتطلب قدرات أكثر تقدمًا. وفي يونيو، يعزز Claude 3.5 Sonnet مكانة الشركة، ولا سيما في مجالات البرمجة وتحليل الوثائق والاستدلال. وفي نوفمبر، تقدم Anthropic بروتوكول سياق النموذج (Model Context Protocol)، المعروف أيضًا باسم MCP. ويسهّل هذا البروتوكول المفتوح ربط أنظمة الذكاء الاصطناعي بالبرمجيات وقواعد البيانات ومصادر المعلومات المختلفة. ويسهم بذلك في تحويل المساعدات الحوارية إلى أدوات قادرة على التفاعل مع بيئات العمل المهنية. وفي العام نفسه، تعلن Amazon عن استثمار إضافي بقيمة أربعة مليارات دولار، مما يرفع إجمالي التزامها المالي إلى ثمانية مليارات دولار.

2025 — الذكاء الاصطناعي يصبح متعاونًا

في عام 2025، تواصل Anthropic أبحاثها مع Claude 3.7 Sonnet، ثم عائلة Claude 4. وتطور الشركة أيضًا Claude Code، وهي أداة تتيح للمطورين العمل مع الذكاء الاصطناعي مباشرة داخل بيئتهم الحاسوبية. وأصبح بإمكان Claude مراجعة مشروع برمجي، واقتراح تعديلات، وتصحيح بعض الأخطاء، والمشاركة في تنفيذ مهام معقدة. ويمثل هذا التطور تحولًا مهمًا. فلم يعد الذكاء الاصطناعي يقتصر على تقديم الإجابات، بل بدأ يتدخل في عمليات عمل تتضمن مراحل متعددة. وتتسارع الاستثمارات أيضًا. ففي سبتمبر 2025، تصل قيمة Anthropic إلى 183 مليار دولار بعد جولة تمويل جديدة. وفي غضون أربع سنوات فقط، تحول مختبر الأبحاث إلى جهة صناعية بارزة.

2026 — صعود تكنولوجي ومالي تاريخي

يمثل عام 2026 مرحلة جديدة في تطور Anthropic. ففي فبراير، تعلن الشركة عن جولة تمويل بقيمة 30 مليار دولار. وبعد بضعة أشهر، في مايو، تجمع 65 مليار دولار إضافية، مما يرفع تقييمها إلى 965 مليار دولار. وعلى الصعيد التكنولوجي، تواصل Anthropic تطوير نماذجها وتعزز أنشطتها في مجالات البرمجة والأمن السيبراني والبحث العلمي والوكلاء الأذكياء. في 9 نوفمبر، تقدم الشركة Claude Fable 5.2 وClaude Mythos 5.2، وهما نموذجان مخصصان، على وجه الخصوص، للأعمال التقنية والعلمية المعقدة. وفي 19 نوفمبر 2026، تدخل Anthropic بورصة ناسداك. وتتيح العملية جمع 81.3 مليار دولار، مسجلةً آنذاك رقمًا قياسيًا تاريخيًا لعملية طرح عام أولي. ويصل تقييم الشركة لفترة وجيزة إلى نحو 2 000 مليار دولار على أساس التخفيف الكامل عند بدء تداول أسهمها في الأسواق المالية. ويرمز هذا الطرح العام الأولي إلى التحول المذهل لشركة علمية ناشئة إلى قوة اقتصادية عالمية.

السلامة في صميم هويتها

تسعى Anthropic إلى التميز من خلال الأهمية التي توليها لسلامة الذكاء الاصطناعي. ويعمل باحثوها، على وجه الخصوص، على قابلية التفسير، وهي تخصص يهدف إلى فهم الآليات الداخلية للنماذج بصورة أفضل. وتدرس الشركة أيضًا المخاطر المرتبطة بالأنظمة المستقلة والسلوكيات المخادعة والاستخدامات الخبيثة للذكاء الاصطناعي. غير أن هذا التوجه لا يعني أن تقنياتها خالية من المخاطر. فمثلها مثل النماذج التوليدية الأخرى، يمكن لـ Claude أن ينتج معلومات غير صحيحة، أو يُظهر تحيزات، أو يرتكب أخطاء تحليلية.

الجدل والتحديات

يصاحب صعود Anthropic عدد من الصعوبات القانونية والاقتصادية والأخلاقية. ويشكل استخدام أعمال محمية بحقوق النشر لتدريب النماذج، على وجه الخصوص، موضوعًا للجدل. وفي يوليو 2026، يوافق قاضٍ اتحادي أمريكي على اتفاق تسوية بقيمة 1.5 مليار دولار في إطار دعوى جماعية رفعها مؤلفون. ويتعين على الشركة أيضًا التعامل مع التكاليف الهائلة لبنيتها التحتية، واحتياجات أنظمتها من الطاقة، والتوترات المتعلقة ببعض الاستخدامات الحكومية والعسكرية. ويثير طرح أسهمها للاكتتاب العام تساؤلًا آخر كيف تحافظ على التزاماتها في مجال المسؤولية مع تلبية التوقعات المالية لمساهميها؟

Anthropic في مواجهة المنافسة العالمية

تعمل Anthropic الآن في قطاع يشهد منافسة شديدة بصورة خاصة. وتستثمر OpenAI وGoogle DeepMind وMeta وMistral AI وDeepSeek وشركات أخرى بكثافة في تطوير أجيال جديدة من الذكاء الاصطناعي. ولم تعد المنافسة تعتمد على قوة النماذج وحدها. فهي تشمل أيضًا موثوقيتها وسرعتها وتكلفتها وقدرتها على استخدام الأدوات ودمجها في الشركات. تسعى Anthropic، من خلال Claude، إلى احتلال مكانة مهمة، لا سيما في مجالات البرمجة والبحث وأتمتة الأنشطة المهنية.

قصة لا تزال فصولها تتشكل

خلال خمس سنوات، انتقلت Anthropic من مختبر بحثي ناشئ إلى عملاق تكنولوجي عالمي. ويسلط مسارها الضوء على التسارع الاستثنائي الذي تشهده صناعة الذكاء الاصطناعي، وكذلك على التناقضات التي ترافق هذه الثورة. وقد تأسست الشركة انطلاقًا من اهتمامات علمية وأخلاقية، ويتعين عليها الآن التوفيق بين التزاماتها الأصلية ونمو اقتصادي كبير. وسيعتمد مستقبلها على ابتكاراتها التكنولوجية بقدر ما يعتمد على قدرتها على تطوير أنظمة موثوقة والحفاظ على المبادئ التي دفعت إلى تأسيسها. إن قصة Anthropic لم تبدأ إلا للتو.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='ar' AND body='في عام 2021، قرر عدد من الباحثين السابقين في OpenAI مغادرة المنظمة لتأسيس شركتهم الخاصة. وكان طموحهم تطوير ذكاء اصطناعي عالي الأداء، وأكثر موثوقية وقابلية للفهم والتحكم أيضًا. وستُحدث هذه الشركة الأمريكية، التي أُطلق عليها اسم Anthropic، تحولًا تدريجيًا في المشهد التكنولوجي العالمي، لتصبح أحد أبرز منافسي OpenAI.

2021 — تأسيس Anthropic

أسس Anthropic سبعة من العاملين السابقين في OpenAI، من بينهم داريو أمودي، ودانييلا أمودي، وتوم براون، وجاك كلارك، وجاريد كابلان، وسام مك كانديليش، وكريستوفر أولا. وكان داريو أمودي، نائب الرئيس السابق للبحث في OpenAI، قد شارك على وجه الخصوص في تطوير نموذجي GPT-2 وGPT-3. ويشترك المؤسسون في مصدر قلق واحد، فكلما ازدادت أنظمة الذكاء الاصطناعي قوة، أصبح التحكم في طريقة عملها وتداعياتها أكثر صعوبة. واتخذت Anthropic صفة شركة المنفعة العامة (Public Benefit Corporation)، وهي صيغة قانونية أمريكية تتيح الجمع بين نشاط تجاري ومهمة تخدم المصلحة العامة.

2022 — فلسفة جديدة للذكاء الاصطناعي

كرست Anthropic سنواتها الأولى للبحث العلمي، ولا سيما لفهم الآليات الداخلية لعمل الشبكات العصبية. وفي ديسمبر 2022، قدمت الشركة طريقة تُسمى Constitutional AI، أو الذكاء الاصطناعي الدستوري. يقوم هذا النهج على تدريب نظام ذكاء اصطناعي بالاستناد إلى مجموعة من المبادئ الصريحة. ويتعلم النموذج، على وجه الخصوص، فحص بعض إجاباته وتصحيحها. والهدف هو تقليل السلوكيات غير المرغوب فيها وزيادة موثوقية الأنظمة، دون ضمان خلوها التام من الأخطاء. وأصبحت هذه الطريقة أحد أبرز ما يميز Anthropic.

2023 — ظهور Claude

في 14 مارس 2023، قدمت Anthropic رسميًا Claude، مساعدها الحواري القائم على الذكاء الاصطناعي التوليدي. ويشير اسمه إلى كلود شانون، عالم الرياضيات الأمريكي الذي يُعد أحد مؤسسي نظرية المعلومات. ويتيح Claude صياغة النصوص وتحليل الوثائق والإجابة عن الأسئلة ومساعدة المطورين في أعمالهم الحاسوبية. وفي يوليو، قدمت Anthropic نموذج Claude 2، وهو جيل محسّن قادر، على وجه الخصوص، على معالجة الوثائق كبيرة الحجم. وجذبت الشركة أيضًا اهتمام عمالقة التكنولوجيا. فقد أعلنت أمازون عن استثمار قد يصل إلى أربعة مليارات دولار، في حين التزمت غوغل باستثمار ما يصل إلى ملياري دولار. أصبح لدى Anthropic الآن شركاء صناعيون قادرون على تزويدها بالموارد الحاسوبية اللازمة لتطويرها. 2024 — بروز منافس حقيقي في 4 مارس 2024، تكشف Anthropic عن Claude 3، وهي عائلة من النماذج تتمحور حول ثلاثة إصدارات: Haiku وSonnet وOpus. يعطي Haiku الأولوية للسرعة وانخفاض التكاليف. ويسعى Sonnet إلى تحقيق التوازن بين الأداء والكفاءة. أما Opus فمخصص للمهام التي تتطلب قدرات أكثر تقدمًا. وفي يونيو، يعزز Claude 3.5 Sonnet مكانة الشركة، ولا سيما في مجالات البرمجة وتحليل الوثائق والاستدلال. وفي نوفمبر، تقدم Anthropic بروتوكول سياق النموذج (Model Context Protocol)، المعروف أيضًا باسم MCP. ويسهّل هذا البروتوكول المفتوح ربط أنظمة الذكاء الاصطناعي بالبرمجيات وقواعد البيانات ومصادر المعلومات المختلفة. ويسهم بذلك في تحويل المساعدات الحوارية إلى أدوات قادرة على التفاعل مع بيئات العمل المهنية. وفي العام نفسه، تعلن Amazon عن استثمار إضافي بقيمة أربعة مليارات دولار، مما يرفع إجمالي التزامها المالي إلى ثمانية مليارات دولار. 2025 — الذكاء الاصطناعي يصبح متعاونًا في عام 2025، تواصل Anthropic أبحاثها مع Claude 3.7 Sonnet، ثم عائلة Claude 4. وتطور الشركة أيضًا Claude Code، وهي أداة تتيح للمطورين العمل مع الذكاء الاصطناعي مباشرة داخل بيئتهم الحاسوبية. وأصبح بإمكان Claude مراجعة مشروع برمجي، واقتراح تعديلات، وتصحيح بعض الأخطاء، والمشاركة في تنفيذ مهام معقدة. ويمثل هذا التطور تحولًا مهمًا. فلم يعد الذكاء الاصطناعي يقتصر على تقديم الإجابات، بل بدأ يتدخل في عمليات عمل تتضمن مراحل متعددة. وتتسارع الاستثمارات أيضًا. ففي سبتمبر 2025، تصل قيمة Anthropic إلى 183 مليار دولار بعد جولة تمويل جديدة. وفي غضون أربع سنوات فقط، تحول مختبر الأبحاث إلى جهة صناعية بارزة. 2026 — صعود تكنولوجي ومالي تاريخي يمثل عام 2026 مرحلة جديدة في تطور Anthropic. ففي فبراير، تعلن الشركة عن جولة تمويل بقيمة 30 مليار دولار. وبعد بضعة أشهر، في مايو، تجمع 65 مليار دولار إضافية، مما يرفع تقييمها إلى 965 مليار دولار. وعلى الصعيد التكنولوجي، تواصل Anthropic تطوير نماذجها وتعزز أنشطتها في مجالات البرمجة والأمن السيبراني والبحث العلمي والوكلاء الأذكياء. في 9 نوفمبر، تقدم الشركة Claude Fable 5.2 وClaude Mythos 5.2، وهما نموذجان مخصصان، على وجه الخصوص، للأعمال التقنية والعلمية المعقدة. وفي 19 نوفمبر 2026، تدخل Anthropic بورصة ناسداك. وتتيح العملية جمع 81.3 مليار دولار، مسجلةً آنذاك رقمًا قياسيًا تاريخيًا لعملية طرح عام أولي. ويصل تقييم الشركة لفترة وجيزة إلى نحو 2 000 مليار دولار على أساس التخفيف الكامل عند بدء تداول أسهمها في الأسواق المالية. ويرمز هذا الطرح العام الأولي إلى التحول المذهل لشركة علمية ناشئة إلى قوة اقتصادية عالمية. السلامة في صميم هويتها تسعى Anthropic إلى التميز من خلال الأهمية التي توليها لسلامة الذكاء الاصطناعي. ويعمل باحثوها، على وجه الخصوص، على قابلية التفسير، وهي discipline تهدف إلى فهم الآليات الداخلية للنماذج بصورة أفضل. وتدرس الشركة أيضًا المخاطر المرتبطة بالأنظمة المستقلة والسلوكيات المخادعة والاستخدامات الخبيثة للذكاء الاصطناعي. غير أن هذا التوجه لا يعني أن تقنياتها خالية من المخاطر. فمثلها مثل النماذج التوليدية الأخرى، يمكن لـ Claude أن ينتج معلومات غير صحيحة، أو يُظهر تحيزات، أو يرتكب أخطاء تحليلية. الجدل والتحديات يصاحب صعود Anthropic عدد من الصعوبات القانونية والاقتصادية والأخلاقية. ويشكل استخدام أعمال محمية بحقوق النشر لتدريب النماذج، على وجه الخصوص، موضوعًا للجدل. وفي يوليو 2026، يوافق قاضٍ اتحادي أمريكي على اتفاق تسوية بقيمة 1.5 مليار دولار في إطار دعوى جماعية رفعها مؤلفون. ويتعين على الشركة أيضًا التعامل مع التكاليف الهائلة لبنيتها التحتية، واحتياجات أنظمتها من الطاقة، والتوترات المتعلقة ببعض الاستخدامات الحكومية والعسكرية. ويثير طرح أسهمها للاكتتاب العام تساؤلًا آخر كيف تحافظ على التزاماتها في مجال المسؤولية مع تلبية التوقعات المالية لمساهميها؟ Anthropic في مواجهة المنافسة العالمية تعمل Anthropic الآن في قطاع يشهد منافسة شديدة بصورة خاصة. وتستثمر OpenAI وGoogle DeepMind وMeta وMistral AI وDeepSeek وشركات أخرى بكثافة في تطوير أجيال جديدة من الذكاء الاصطناعي. ولم تعد المنافسة تعتمد على قوة النماذج وحدها. فهي تشمل أيضًا موثوقيتها وسرعتها وتكلفتها وقدرتها على استخدام الأدوات ودمجها في الشركات. تسعى Anthropic، من خلال Claude، إلى احتلال مكانة مهمة، لا سيما في مجالات البرمجة والبحث وأتمتة الأنشطة المهنية. قصة لا تزال فصولها تتشكل خلال خمس سنوات، انتقلت Anthropic من مختبر بحثي ناشئ إلى عملاق تكنولوجي عالمي. ويسلط مسارها الضوء على التسارع الاستثنائي الذي تشهده صناعة الذكاء الاصطناعي، وكذلك على التناقضات التي ترافق هذه الثورة. وقد تأسست الشركة انطلاقًا من اهتمامات علمية وأخلاقية، ويتعين عليها الآن التوفيق بين التزاماتها الأصلية ونمو اقتصادي كبير. وسيعتمد مستقبلها على ابتكاراتها التكنولوجية بقدر ما يعتمد على قدرتها على تطوير أنظمة موثوقة والحفاظ على المبادئ التي دفعت إلى تأسيسها. إن قصة Anthropic لم تبدأ إلا للتو.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3a5df3e9-3e15-4154-b005-56a1de0e2237-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='en';
UPDATE content_translations SET body='In 2021, several former OpenAI researchers decide to leave the organization to found their own company. Their ambition is to develop artificial intelligence that is highly capable, while also being more reliable, understandable and controllable. Named Anthropic, this American company will gradually shake up the global technology landscape and become one of OpenAI’s main competitors. 2021 — The birth of Anthropic Anthropic is founded by seven former OpenAI employees, including Dario Amodei, Daniela Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish and Christopher Olah. Dario Amodei, formerly vice president of research at OpenAI, had notably contributed to the development of the GPT-2 and GPT-3 models. The founders share a common concern: as artificial intelligence systems become more powerful, their functioning and consequences become harder to control. Anthropic adopts the status of a Public Benefit Corporation, an American legal structure that allows a commercial activity to be combined with a public interest mission.

2022 — A new philosophy of artificial intelligence

Anthropic devotes its early years to scientific research, particularly to understanding the internal workings of neural networks. In December 2022, the company introduces a method called Constitutional AI, or constitutional artificial intelligence. This approach involves training an artificial intelligence system based on a set of explicit principles. In particular, the model learns to examine and correct some of its own responses. The aim is to reduce undesirable behavior and make systems more reliable, without guaranteeing the complete absence of errors. This method becomes one of Anthropic’s main distinguishing features.

2023 — The birth of Claude

On March 14, 2023, Anthropic officially introduces Claude, its conversational assistant based on generative artificial intelligence. Its name refers to Claude Shannon, an American mathematician considered one of the founders of information theory. Claude can write texts, analyze documents, answer questions and assist developers with their computing work. In July, Anthropic introduces Claude 2, an improved generation capable, in particular, of processing lengthy documents. The company also attracts the attention of technology giants. Amazon announces an investment of up to four billion dollars, while Google commits to investing up to two billion dollars. Anthropic now has industrial partners capable of providing the computing resources necessary for its development.

2024 — The emergence of a genuine competitor

On March 4, 2024, Anthropic unveiled Claude 3, a family of models organized around three versions: Haiku, Sonnet and Opus. Haiku prioritizes speed and low costs. Sonnet seeks a balance between performance and efficiency. Opus is intended for tasks requiring more advanced capabilities. In June, Claude 3.5 Sonnet strengthened the company''s position, particularly in programming, document analysis and reasoning. In November, Anthropic introduced the Model Context Protocol, also known as MCP. This open protocol makes it easier to connect artificial intelligence systems to software, databases and various sources of information. It thus helps transform conversational assistants into tools capable of interacting with professional environments. That same year, Amazon announced an additional investment of four billion dollars, bringing its total financial commitment to eight billion.

2025 — Artificial intelligence becomes a collaborator

In 2025, Anthropic continued its research with Claude 3.7 Sonnet, followed by the Claude 4 family. The company also developed Claude Code, a tool that allows developers to work with artificial intelligence directly in their computing environment. Claude can now examine a software project, propose modifications, fix certain errors and assist in carrying out complex tasks. This development marks an important transition. Artificial intelligence is no longer limited to providing answers; it is beginning to participate in workflows involving multiple steps. Investments are also accelerating. In September 2025, Anthropic reached a valuation of 183 billion dollars following another fundraising round. In just four years, the research laboratory had become a leading industrial player.

2026 — A historic technological and financial rise

The year 2026 marks a new stage in Anthropic''s development. In February, the company announced a fundraising round of 30 billion dollars. A few months later, in May, it raised an additional 65 billion dollars, bringing its valuation to 965 billion dollars. On the technological front, Anthropic continues to develop its models and expand its activities in programming, cybersecurity, scientific research and intelligent agents. On November 9, the company introduces Claude Fable 5.2 and Claude Mythos 5.2, two models designed particularly for complex technical and scientific work.

On November 19, 2026, Anthropic makes its debut on Nasdaq. The offering raises $81.3 billion, setting a historic record at the time for an initial public offering. The company''s valuation briefly reaches approximately $2 trillion on a fully diluted basis during its debut on the financial markets. This initial public offering symbolizes the spectacular transformation of a young scientific company into a global economic powerhouse.

**Safety at the heart of its identity**

Anthropic seeks to distinguish itself through the importance it places on artificial intelligence safety. Its researchers work particularly on interpretability, a discipline that aims to better understand the internal mechanisms of models. The company also studies the risks associated with autonomous systems, deceptive behavior, and malicious uses of artificial intelligence.

However, this focus does not mean that its technologies are free of risks. Like other generative models, Claude can produce incorrect information, exhibit biases, or make analytical errors.

**Controversies and challenges**

Anthropic''s rise is accompanied by legal, economic, and ethical difficulties. In particular, the use of copyrighted works to train models is a subject of controversy. In July 2026, a US federal judge approves a $1.5 billion settlement agreement in a class action brought by authors.

The company must also contend with the considerable costs of its infrastructure, the energy needs of its systems, and tensions surrounding certain government and military uses. Its initial public offering raises another question: how can it preserve its commitments to responsibility while meeting the financial expectations of its shareholders?

**Anthropic faces global competition**

Anthropic now operates in a particularly competitive sector. OpenAI, Google DeepMind, Meta, Mistral AI, DeepSeek, and other companies are investing heavily in the development of new generations of artificial intelligence. Competition no longer rests solely on the power of models. It also concerns their reliability, speed, cost, ability to use tools, and integration into businesses. With Claude, Anthropic is seeking, among other things, to establish a significant presence in the fields of programming, research, and the automation of professional activities.

A story still unfolding

In five years, Anthropic has gone from being a young research laboratory to a global technology giant. Its trajectory illustrates the exceptional acceleration of the artificial intelligence industry, as well as the contradictions that accompany this revolution. Founded around scientific and ethical concerns, the company must now reconcile its longstanding commitments with considerable economic growth. Its future will depend as much on its technological innovations as on its ability to develop reliable systems and preserve the principles that motivated its creation. Anthropic’s story is only just beginning.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='en' AND body='In 2021, several former OpenAI researchers decide to leave the organization to found their own company. Their ambition is to develop artificial intelligence that is highly capable, while also being more reliable, understandable and controllable. Named Anthropic, this American company will gradually shake up the global technology landscape and become one of OpenAI’s main competitors. 2021 — The birth of Anthropic Anthropic is founded by seven former OpenAI employees, including Dario Amodei, Daniela Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish and Christopher Olah. Dario Amodei, formerly vice president of research at OpenAI, had notably contributed to the development of the GPT-2 and GPT-3 models. The founders share a common concern: as artificial intelligence systems become more powerful, their functioning and consequences become harder to control. Anthropic adopts the status of a Public Benefit Corporation, an American legal structure that allows a commercial activity to be combined with a public interest mission. 2022 — A new philosophy of artificial intelligence Anthropic devotes its early years to scientific research, particularly to understanding the internal workings of neural networks. In December 2022, the company introduces a method called Constitutional AI, or constitutional artificial intelligence. This approach involves training an artificial intelligence system based on a set of explicit principles. In particular, the model learns to examine and correct some of its own responses. The aim is to reduce undesirable behavior and make systems more reliable, without guaranteeing the complete absence of errors. This method becomes one of Anthropic’s main distinguishing features. 2023 — The birth of Claude On March 14, 2023, Anthropic officially introduces Claude, its conversational assistant based on generative artificial intelligence. Its name refers to Claude Shannon, an American mathematician considered one of the founders of information theory. Claude can write texts, analyze documents, answer questions and assist developers with their computing work. In July, Anthropic introduces Claude 2, an improved generation capable, in particular, of processing lengthy documents. The company also attracts the attention of technology giants. Amazon announces an investment of up to four billion dollars, while Google commits to investing up to two billion dollars. Anthropic now has industrial partners capable of providing the computing resources necessary for its development. 2024 — The emergence of a genuine competitor On March 4, 2024, Anthropic unveiled Claude 3, a family of models organized around three versions: Haiku, Sonnet and Opus. Haiku prioritizes speed and low costs. Sonnet seeks a balance between performance and efficiency. Opus is intended for tasks requiring more advanced capabilities. In June, Claude 3.5 Sonnet strengthened the company''s position, particularly in programming, document analysis and reasoning. In November, Anthropic introduced the Model Context Protocol, also known as MCP. This open protocol makes it easier to connect artificial intelligence systems to software, databases and various sources of information. It thus helps transform conversational assistants into tools capable of interacting with professional environments. That same year, Amazon announced an additional investment of four billion dollars, bringing its total financial commitment to eight billion. 2025 — Artificial intelligence becomes a collaborator In 2025, Anthropic continued its research with Claude 3.7 Sonnet, followed by the Claude 4 family. The company also developed Claude Code, a tool that allows developers to work with artificial intelligence directly in their computing environment. Claude can now examine a software project, propose modifications, fix certain errors and assist in carrying out complex tasks. This development marks an important transition. Artificial intelligence is no longer limited to providing answers; it is beginning to participate in workflows involving multiple steps. Investments are also accelerating. In September 2025, Anthropic reached a valuation of 183 billion dollars following another fundraising round. In just four years, the research laboratory had become a leading industrial player. 2026 — A historic technological and financial rise The year 2026 marks a new stage in Anthropic''s development. In February, the company announced a fundraising round of 30 billion dollars. A few months later, in May, it raised an additional 65 billion dollars, bringing its valuation to 965 billion dollars. On the technological front, Anthropic continues to develop its models and expand its activities in programming, cybersecurity, scientific research and intelligent agents. On November 9, the company introduces Claude Fable 5.2 and Claude Mythos 5.2, two models designed particularly for complex technical and scientific work.

On November 19, 2026, Anthropic makes its debut on Nasdaq. The offering raises $81.3 billion, setting a historic record at the time for an initial public offering. The company''s valuation briefly reaches approximately $2 trillion on a fully diluted basis during its debut on the financial markets. This initial public offering symbolizes the spectacular transformation of a young scientific company into a global economic powerhouse.

**Safety at the heart of its identity**

Anthropic seeks to distinguish itself through the importance it places on artificial intelligence safety. Its researchers work particularly on interpretability, a discipline that aims to better understand the internal mechanisms of models. The company also studies the risks associated with autonomous systems, deceptive behavior, and malicious uses of artificial intelligence.

However, this focus does not mean that its technologies are free of risks. Like other generative models, Claude can produce incorrect information, exhibit biases, or make analytical errors.

**Controversies and challenges**

Anthropic''s rise is accompanied by legal, economic, and ethical difficulties. In particular, the use of copyrighted works to train models is a subject of controversy. In July 2026, a US federal judge approves a $1.5 billion settlement agreement in a class action brought by authors.

The company must also contend with the considerable costs of its infrastructure, the energy needs of its systems, and tensions surrounding certain government and military uses. Its initial public offering raises another question: how can it preserve its commitments to responsibility while meeting the financial expectations of its shareholders?

**Anthropic faces global competition**

Anthropic now operates in a particularly competitive sector. OpenAI, Google DeepMind, Meta, Mistral AI, DeepSeek, and other companies are investing heavily in the development of new generations of artificial intelligence. Competition no longer rests solely on the power of models. It also concerns their reliability, speed, cost, ability to use tools, and integration into businesses. With Claude, Anthropic is seeking, among other things, to establish a significant presence in the fields of programming, research, and the automation of professional activities. A story still unfolding In five years, Anthropic has gone from being a young research laboratory to a global technology giant. Its trajectory illustrates the exceptional acceleration of the artificial intelligence industry, as well as the contradictions that accompany this revolution. Founded around scientific and ethical concerns, the company must now reconcile its longstanding commitments with considerable economic growth. Its future will depend as much on its technological innovations as on its ability to develop reliable systems and preserve the principles that motivated its creation. Anthropic’s story is only just beginning.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3a5df3e9-3e15-4154-b005-56a1de0e2237-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='es';
UPDATE content_translations_extra SET body='En 2021, varios antiguos investigadores de OpenAI deciden abandonar la organización para fundar su propia empresa. Su ambición es desarrollar una inteligencia artificial de alto rendimiento que sea también más fiable, comprensible y controlable. Bautizada como Anthropic, esta empresa estadounidense irá transformando el panorama tecnológico mundial hasta convertirse en uno de los principales competidores de OpenAI.

2021 — El nacimiento de Anthropic

Anthropic es fundada por siete antiguos colaboradores de OpenAI, entre ellos Dario Amodei, Daniela Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish y Christopher Olah. Dario Amodei, exvicepresidente responsable de investigación en OpenAI, había participado en particular en el desarrollo de los modelos GPT-2 y GPT-3.

Los fundadores comparten una preocupación: a medida que las inteligencias artificiales adquieren mayor potencia, resulta más difícil controlar su funcionamiento y sus consecuencias. Anthropic adopta la figura jurídica de Public Benefit Corporation, una forma jurídica estadounidense que permite combinar una actividad comercial con una misión de interés general.

2022 — Una nueva filosofía de la inteligencia artificial

Anthropic dedica sus primeros años a la investigación científica, especialmente a comprender el funcionamiento interno de las redes neuronales. En diciembre de 2022, la empresa presenta un método denominado Constitutional AI, o inteligencia artificial constitucional.

Este enfoque consiste en entrenar una inteligencia artificial a partir de un conjunto de principios explícitos. El modelo aprende, entre otras cosas, a examinar y corregir algunas de sus propias respuestas. El objetivo es reducir los comportamientos indeseables y hacer que los sistemas sean más fiables, sin garantizar por ello la ausencia total de errores. Este método se convierte en uno de los principales rasgos distintivos de Anthropic.

2023 — El nacimiento de Claude

El 14 de marzo de 2023, Anthropic presenta oficialmente Claude, su asistente conversacional basado en inteligencia artificial generativa. Su nombre hace referencia a Claude Shannon, matemático estadounidense considerado uno de los fundadores de la teoría de la información.

Claude permite redactar textos, analizar documentos, responder preguntas y asistir a los desarrolladores en sus tareas informáticas. En julio, Anthropic presenta Claude 2, una generación mejorada capaz, en particular, de procesar documentos extensos.

La empresa también atrae la atención de los gigantes tecnológicos. Amazon anuncia una inversión que podría alcanzar los cuatro mil millones de dólares, mientras que Google se compromete a invertir hasta dos mil millones de dólares. Anthropic cuenta ahora con socios industriales capaces de proporcionarle los recursos informáticos necesarios para su desarrollo.

2024 — La aparición de un verdadero competidor

El 4 de marzo de 2024, Anthropic revela Claude 3, una familia de modelos organizada en torno a tres versiones: Haiku, Sonnet y Opus. Haiku prioriza la rapidez y los costes reducidos. Sonnet busca un equilibrio entre rendimiento y eficiencia. Opus está destinado a tareas que requieren capacidades más avanzadas.

En junio, Claude 3.5 Sonnet refuerza la posición de la empresa, especialmente en programación, análisis de documentos y razonamiento. En noviembre, Anthropic presenta el Model Context Protocol, también llamado MCP. Este protocolo abierto facilita la conexión de las inteligencias artificiales con programas informáticos, bases de datos y diversas fuentes de información. Contribuye así a transformar los asistentes conversacionales en herramientas capaces de interactuar con entornos profesionales.

Ese mismo año, Amazon anuncia una inversión adicional de cuatro mil millones de dólares, lo que eleva su compromiso financiero total a ocho mil millones.

2025 — La inteligencia artificial se convierte en colaboradora

En 2025, Anthropic continúa sus investigaciones con Claude 3.7 Sonnet y, posteriormente, con la familia Claude 4. La empresa también desarrolla Claude Code, una herramienta que permite a los desarrolladores trabajar con una inteligencia artificial directamente en su entorno informático.

Claude puede ahora examinar un proyecto de software, proponer modificaciones, corregir determinados errores y participar en la ejecución de tareas complejas. Esta evolución marca una transición importante. La inteligencia artificial ya no se limita a proporcionar respuestas; empieza a intervenir en procesos de trabajo que constan de varias etapas.

Las inversiones también se aceleran. En septiembre de 2025, Anthropic alcanza una valoración de 183 mil millones de dólares tras una nueva ronda de financiación. En apenas cuatro años, el laboratorio de investigación se ha convertido en un actor industrial de primer orden.

2026 — Un ascenso tecnológico y financiero histórico

El año 2026 marca una nueva etapa en el desarrollo de Anthropic. En febrero, la empresa anuncia una captación de fondos de 30 mil millones de dólares. Unos meses después, en mayo, reúne otros 65 mil millones de dólares, elevando su valoración a 965 mil millones de dólares.

En el plano tecnológico, Anthropic continúa desarrollando sus modelos y refuerza sus actividades en programación, ciberseguridad, investigación científica y agentes inteligentes. El 9 de noviembre, la empresa presenta Claude Fable 5.2 y Claude Mythos 5.2, dos modelos destinados especialmente a trabajos técnicos y científicos complejos.

El 19 de noviembre de 2026, Anthropic debuta en el Nasdaq. La operación permite captar 81,3 mil millones de dólares, estableciendo entonces un récord histórico para una oferta pública inicial. La valoración de la empresa alcanza brevemente unos 2 000 mil millones de dólares sobre una base de capital plenamente diluido durante su debut en los mercados financieros. Esta salida a bolsa simboliza la espectacular transformación de una joven empresa científica en una potencia económica mundial.

La seguridad, en el corazón de su identidad

Anthropic busca distinguirse por la importancia que concede a la seguridad de la inteligencia artificial. Sus investigadores trabajan, en particular, en la interpretabilidad, una disciplina que busca comprender mejor los mecanismos internos de los modelos. La empresa también estudia los riesgos relacionados con los sistemas autónomos, los comportamientos engañosos y los usos maliciosos de la inteligencia artificial.

Sin embargo, esta orientación no significa que sus tecnologías estén exentas de riesgos. Como otros modelos generativos, Claude puede producir información incorrecta, presentar sesgos o cometer errores de análisis.

Las controversias y los desafíos

El ascenso de Anthropic va acompañado de dificultades jurídicas, económicas y éticas. La utilización de obras protegidas por derechos de autor para entrenar los modelos constituye un tema de especial controversia. En julio de 2026, un juez federal estadounidense aprueba un acuerdo de conciliación de 1,5 mil millones de dólares en el marco de una demanda colectiva presentada por autores.

La empresa también debe afrontar los considerables costes de sus infraestructuras, las necesidades energéticas de sus sistemas y las tensiones relativas a determinados usos gubernamentales y militares. Su salida a bolsa plantea otra pregunta: ¿cómo preservar sus compromisos en materia de responsabilidad y, al mismo tiempo, responder a las expectativas financieras de sus accionistas?

Anthropic frente a la competencia mundial

Anthropic opera ahora en un sector especialmente competitivo. OpenAI, Google DeepMind, Meta, Mistral AI, DeepSeek y otras empresas invierten masivamente en el desarrollo de nuevas generaciones de inteligencia artificial.

La competencia ya no se basa únicamente en la potencia de los modelos. También abarca su fiabilidad, rapidez, coste, capacidad para utilizar herramientas e integración en las empresas. Con Claude, Anthropic busca ocupar un lugar destacado, especialmente en la programación, la investigación y la automatización de las actividades profesionales.

Una historia todavía en construcción

En cinco años, Anthropic pasó de ser un joven laboratorio de investigación a convertirse en un gigante tecnológico mundial. Su trayectoria ilustra la extraordinaria aceleración de la industria de la inteligencia artificial, así como las contradicciones que acompañan a esta revolución.

Fundada en torno a preocupaciones científicas y éticas, la empresa debe ahora conciliar sus compromisos históricos con un crecimiento económico considerable. Su futuro dependerá tanto de sus innovaciones tecnológicas como de su capacidad para desarrollar sistemas fiables y preservar los principios que motivaron su creación. La historia de Anthropic no ha hecho más que empezar.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='es' AND body='En 2021, varios antiguos investigadores de OpenAI deciden abandonar la organización para fundar su propia empresa. Su ambición es desarrollar una inteligencia artificial de alto rendimiento que sea también más fiable, comprensible y controlable. Bautizada como Anthropic, esta empresa estadounidense irá transformando el panorama tecnológico mundial hasta convertirse en uno de los principales competidores de OpenAI.

2021 — El nacimiento de Anthropic

Anthropic es fundada por siete antiguos colaboradores de OpenAI, entre ellos Dario Amodei, Daniela Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish y Christopher Olah. Dario Amodei, exvicepresidente responsable de investigación en OpenAI, había participado en particular en el desarrollo de los modelos GPT-2 y GPT-3.

Los fundadores comparten una preocupación: a medida que las inteligencias artificiales adquieren mayor potencia, resulta más difícil controlar su funcionamiento y sus consecuencias. Anthropic adopta la figura jurídica de Public Benefit Corporation, una forma jurídica estadounidense que permite combinar una actividad comercial con una misión de interés general.

2022 — Una nueva filosofía de la inteligencia artificial

Anthropic dedica sus primeros años a la investigación científica, especialmente a comprender el funcionamiento interno de las redes neuronales. En diciembre de 2022, la empresa presenta un método denominado Constitutional AI, o inteligencia artificial constitucional.

Este enfoque consiste en entrenar una inteligencia artificial a partir de un conjunto de principios explícitos. El modelo aprende, entre otras cosas, a examinar y corregir algunas de sus propias respuestas. El objetivo es reducir los comportamientos indeseables y hacer que los sistemas sean más fiables, sin garantizar por ello la ausencia total de errores. Este método se convierte en uno de los principales rasgos distintivos de Anthropic.

2023 — El nacimiento de Claude

El 14 de marzo de 2023, Anthropic presenta oficialmente Claude, su asistente conversacional basado en inteligencia artificial generativa. Su nombre hace referencia a Claude Shannon, matemático estadounidense considerado uno de los fundadores de la teoría de la información.

Claude permite redactar textos, analizar documentos, responder preguntas y asistir a los desarrolladores en sus tareas informáticas. En julio, Anthropic presenta Claude 2, una generación mejorada capaz, en particular, de procesar documentos extensos.

La empresa también atrae la atención de los gigantes tecnológicos. Amazon anuncia una inversión que podría alcanzar los cuatro mil millones de dólares, mientras que Google se compromete a invertir hasta dos mil millones de dólares. Anthropic cuenta ahora con socios industriales capaces de proporcionarle los recursos informáticos necesarios para su desarrollo.

2024 — La aparición de un verdadero competidor

El 4 de marzo de 2024, Anthropic revela Claude 3, una familia de modelos organizada en torno a tres versiones: Haiku, Sonnet y Opus. Haiku prioriza la rapidez y los costes reducidos. Sonnet busca un equilibrio entre rendimiento y eficiencia. Opus está destinado a tareas que requieren capacidades más avanzadas.

En junio, Claude 3.5 Sonnet refuerza la posición de la empresa, especialmente en programación, análisis de documentos y razonamiento. En noviembre, Anthropic presenta el Model Context Protocol, también llamado MCP. Este protocolo abierto facilita la conexión de las inteligencias artificiales con programas informáticos, bases de datos y diversas fuentes de información. Contribuye así a transformar los asistentes conversacionales en herramientas capaces de interactuar con entornos profesionales.

Ese mismo año, Amazon anuncia una inversión adicional de cuatro mil millones de dólares, lo que eleva su compromiso financiero total a ocho mil millones.

2025 — La inteligencia artificial se convierte en colaboradora

En 2025, Anthropic continúa sus investigaciones con Claude 3.7 Sonnet y, posteriormente, con la familia Claude 4. La empresa también desarrolla Claude Code, una herramienta que permite a los desarrolladores trabajar con una inteligencia artificial directamente en su entorno informático.

Claude puede ahora examinar un proyecto de software, proponer modificaciones, corregir determinados errores y participar en la ejecución de tareas complejas. Esta evolución marca una transición importante. La inteligencia artificial ya no se limita a proporcionar respuestas; empieza a intervenir en procesos de trabajo que constan de varias etapas.

Las inversiones también se aceleran. En septiembre de 2025, Anthropic alcanza una valoración de 183 mil millones de dólares tras una nueva ronda de financiación. En apenas cuatro años, el laboratorio de investigación se ha convertido en un actor industrial de primer orden.

2026 — Un ascenso tecnológico y financiero histórico

El año 2026 marca una nueva etapa en el desarrollo de Anthropic. En febrero, la empresa anuncia una captación de fondos de 30 mil millones de dólares. Unos meses después, en mayo, reúne otros 65 mil millones de dólares, elevando su valoración a 965 mil millones de dólares.

En el plano tecnológico, Anthropic continúa desarrollando sus modelos y refuerza sus actividades en programación, ciberseguridad, investigación científica y agentes inteligentes. El 9 de noviembre, la empresa presenta Claude Fable 5.2 y Claude Mythos 5.2, dos modelos destinados especialmente a trabajos técnicos y científicos complejos.

El 19 de noviembre de 2026, Anthropic debuta en el Nasdaq. La operación permite captar 81,3 mil millones de dólares, estableciendo entonces un récord histórico para una oferta pública inicial. La valoración de la empresa alcanza brevemente unos 2 000 mil millones de dólares sobre una base de capital plenamente diluido durante su debut en los mercados financieros. Esta salida a bolsa simboliza la espectacular transformación de una joven empresa científica en una potencia económica mundial.

La seguridad, en el corazón de su identidad

Anthropic busca distinguirse por la importancia que concede a la seguridad de la inteligencia artificial. Sus investigadores trabajan, en particular, en la interpretabilidad, una disciplina que busca comprender mejor los mecanismos internos de los modelos. La empresa también estudia los riesgos relacionados con los sistemas autónomos, los comportamientos engañosos y los usos maliciosos de la inteligencia artificial.

Sin embargo, esta orientación no significa que sus tecnologías estén exentas de riesgos. Como otros modelos generativos, Claude puede producir información incorrecta, presentar sesgos o cometer errores de análisis.

Las controversias y los desafíos

El ascenso de Anthropic va acompañado de dificultades jurídicas, económicas y éticas. La utilización de obras protegidas por derechos de autor para entrenar los modelos constituye un tema de especial controversia. En julio de 2026, un juez federal estadounidense aprueba un acuerdo de resolución de 1,5 mil millones de dólares en el marco de una demanda colectiva presentada por autores.

La empresa también debe afrontar los considerables costes de sus infraestructuras, las necesidades energéticas de sus sistemas y las tensiones relativas a determinados usos gubernamentales y militares. Su salida a bolsa plantea otra pregunta: ¿cómo preservar sus compromisos en materia de responsabilidad y, al mismo tiempo, responder a las expectativas financieras de sus accionistas?

Anthropic frente a la competencia mundial

Anthropic opera ahora en un sector especialmente competitivo. OpenAI, Google DeepMind, Meta, Mistral AI, DeepSeek y otras empresas invierten masivamente en el desarrollo de nuevas generaciones de inteligencia artificial.

La competencia ya no se basa únicamente en la potencia de los modelos. También abarca su fiabilidad, rapidez, coste, capacidad para utilizar herramientas e integración en las empresas. Con Claude, Anthropic busca ocupar un lugar destacado, especialmente en la programación, la investigación y la automatización de las actividades profesionales.

Una historia todavía en construcción

En cinco años, Anthropic pasó de ser un joven laboratorio de investigación a convertirse en un gigante tecnológico mundial. Su trayectoria ilustra la extraordinaria aceleración de la industria de la inteligencia artificial, así como las contradicciones que acompañan a esta revolución.

Fundada en torno a preocupaciones científicas y éticas, la empresa debe ahora conciliar sus compromisos históricos con un crecimiento económico considerable. Su futuro dependerá tanto de sus innovaciones tecnológicas como de su capacidad para desarrollar sistemas fiables y preservar los principios que motivaron su creación. La historia de Anthropic no ha hecho más que empezar.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-3a5df3e9-3e15-4154-b005-56a1de0e2237-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='pt';
UPDATE content_translations_extra SET body='Em 2021, vários antigos pesquisadores da OpenAI decidem deixar a organização para fundar sua própria empresa. Sua ambição é desenvolver uma inteligência artificial de alto desempenho, mas também mais confiável, compreensível e controlável. Batizada de Anthropic, essa empresa americana transformaria gradualmente o cenário tecnológico mundial e se tornaria uma das principais concorrentes da OpenAI.

2021 — O nascimento da Anthropic

A Anthropic é fundada por sete antigos colaboradores da OpenAI, entre eles Dario Amodei, Daniela Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish e Christopher Olah. Dario Amodei, ex-vice-presidente responsável pela pesquisa na OpenAI, havia participado especialmente do desenvolvimento dos modelos GPT-2 e GPT-3.

Os fundadores compartilham uma preocupação: à medida que as inteligências artificiais se tornam mais poderosas, seu funcionamento e suas consequências ficam mais difíceis de controlar. A Anthropic adota a categoria jurídica de Public Benefit Corporation, uma forma jurídica americana que permite associar uma atividade comercial a uma missão de interesse público.

2022 — Uma nova filosofia da inteligência artificial

A Anthropic dedica seus primeiros anos à pesquisa científica, especialmente à compreensão do funcionamento interno das redes neurais. Em dezembro de 2022, a empresa apresenta um método chamado Constitutional AI, ou inteligência artificial constitucional.

Essa abordagem consiste em treinar uma inteligência artificial com base em um conjunto de princípios explícitos. O modelo aprende, entre outras coisas, a examinar e corrigir algumas de suas próprias respostas. O objetivo é reduzir comportamentos indesejados e tornar os sistemas mais confiáveis, sem, contudo, garantir a ausência total de erros. Esse método se torna um dos principais diferenciais da Anthropic.

2023 — O nascimento de Claude

Em 14 de março de 2023, a Anthropic apresenta oficialmente Claude, seu assistente conversacional baseado em inteligência artificial generativa. Seu nome faz referência a Claude Shannon, matemático americano considerado um dos fundadores da teoria da informação.

Claude permite redigir textos, analisar documentos, responder a perguntas e auxiliar desenvolvedores em seus trabalhos de informática. Em julho, a Anthropic apresenta Claude 2, uma geração aprimorada, capaz, em particular, de processar documentos extensos.

A empresa também atrai a atenção dos gigantes da tecnologia. A Amazon anuncia um investimento que pode chegar a quatro bilhões de dólares, enquanto o Google se compromete a investir até dois bilhões de dólares. A Anthropic passa a contar com parceiros industriais capazes de fornecer os recursos computacionais necessários ao seu desenvolvimento.

2024 — O surgimento de um verdadeiro concorrente

Em 4 de março de 2024, a Anthropic revela Claude 3, uma família de modelos organizada em torno de três versões: Haiku, Sonnet e Opus. Haiku privilegia a rapidez e os custos reduzidos. Sonnet busca um equilíbrio entre desempenho e eficiência. Opus é destinado a tarefas que exigem capacidades mais avançadas.

Em junho, Claude 3.5 Sonnet reforça a posição da empresa, especialmente nas áreas de programação, análise de documentos e raciocínio. Em novembro, a Anthropic apresenta o Model Context Protocol, também chamado de MCP. Esse protocolo aberto facilita a conexão das inteligências artificiais a softwares, bancos de dados e diferentes fontes de informação. Assim, contribui para transformar os assistentes conversacionais em ferramentas capazes de interagir com ambientes profissionais.

No mesmo ano, a Amazon anuncia um investimento adicional de quatro bilhões de dólares, elevando seu compromisso financeiro total a oito bilhões.

2025 — A inteligência artificial se torna uma colaboradora

Em 2025, a Anthropic prossegue suas pesquisas com Claude 3.7 Sonnet e, depois, com a família Claude 4. A empresa também desenvolve Claude Code, uma ferramenta que permite aos desenvolvedores trabalhar com uma inteligência artificial diretamente em seu ambiente computacional.

Claude agora pode examinar um projeto de software, propor modificações, corrigir determinados erros e participar da execução de tarefas complexas. Essa evolução marca uma transição importante. A inteligência artificial deixa de se limitar ao fornecimento de respostas e começa a intervir em processos de trabalho que envolvem várias etapas.

Os investimentos também se aceleraram. Em setembro de 2025, a Anthropic atinge uma avaliação de 183 bilhões de dólares após uma nova rodada de captação de recursos. Em apenas quatro anos, o laboratório de pesquisa se tornou um ator industrial de primeira grandeza.

2026 — Uma ascensão tecnológica e financeira histórica

O ano de 2026 marca uma nova etapa no desenvolvimento da Anthropic. Em fevereiro, a empresa anuncia uma captação de 30 bilhões de dólares. Alguns meses depois, em maio, reúne outros 65 bilhões de dólares, elevando sua avaliação a 965 bilhões de dólares.

No plano tecnológico, a Anthropic prossegue com o desenvolvimento de seus modelos e reforça suas atividades em programação, segurança cibernética, pesquisa científica e agentes inteligentes. Em 9 de novembro, a empresa apresenta Claude Fable 5.2 e Claude Mythos 5.2, dois modelos destinados especialmente a trabalhos técnicos e científicos complexos.

Em 19 de novembro de 2026, a Anthropic estreia na Nasdaq. A operação permite captar 81,3 bilhões de dólares, estabelecendo então um recorde histórico para uma oferta pública inicial. A avaliação da empresa atinge brevemente cerca de 2 000 bilhões de dólares em base totalmente diluída durante sua estreia nos mercados financeiros. Essa abertura de capital simboliza a transformação espetacular de uma jovem empresa científica em uma potência econômica mundial.

A segurança no centro de sua identidade

A Anthropic procura se distinguir pela importância que atribui à segurança da inteligência artificial. Seus pesquisadores trabalham especialmente com a interpretabilidade, uma disciplina que busca compreender melhor os mecanismos internos dos modelos. A empresa também estuda os riscos ligados aos sistemas autônomos, aos comportamentos enganosos e aos usos maliciosos da inteligência artificial.

Entretanto, essa orientação não significa que suas tecnologias estejam livres de riscos. Como outros modelos generativos, Claude pode produzir informações incorretas, apresentar vieses ou cometer erros de análise.

As controvérsias e os desafios

A ascensão da Anthropic é acompanhada de dificuldades jurídicas, econômicas e éticas. A utilização de obras protegidas por direitos autorais para treinar os modelos constitui um tema particularmente controverso. Em julho de 2026, um juiz federal americano aprova um acordo de 1,5 bilhão de dólares no âmbito de uma ação coletiva movida por autores.

A empresa também precisa lidar com os custos consideráveis de sua infraestrutura, as necessidades energéticas de seus sistemas e as tensões relativas a determinados usos governamentais e militares. Sua abertura de capital suscita outra questão: como preservar seus compromissos em matéria de responsabilidade e, ao mesmo tempo, atender às expectativas financeiras de seus acionistas?

A Anthropic diante da concorrência mundial

A Anthropic atua agora em um setor particularmente competitivo. OpenAI, Google DeepMind, Meta, Mistral AI, DeepSeek e outras empresas investem maciçamente no desenvolvimento de novas gerações de inteligência artificial.

A competição já não se baseia apenas na potência dos modelos. Ela também envolve sua confiabilidade, rapidez, custo, capacidade de usar ferramentas e integração nas empresas. Com Claude, a Anthropic busca ocupar um lugar de destaque, especialmente nas áreas de programação, pesquisa e automação das atividades profissionais.

Uma história ainda em construção

Em cinco anos, a Anthropic passou de um jovem laboratório de pesquisa a um gigante tecnológico mundial. Sua trajetória ilustra a aceleração excepcional da indústria de inteligência artificial, bem como as contradições que acompanham essa revolução.

Fundada em torno de preocupações científicas e éticas, a empresa precisa agora conciliar seus compromissos históricos com um crescimento econômico considerável. Seu futuro dependerá tanto de suas inovações tecnológicas quanto de sua capacidade de desenvolver sistemas confiáveis e preservar os princípios que motivaram sua criação. A história da Anthropic está apenas começando.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='3a5df3e9-3e15-4154-b005-56a1de0e2237' AND locale='pt' AND body='Em 2021, vários antigos pesquisadores da OpenAI decidem deixar a organização para fundar sua própria empresa. Sua ambição é desenvolver uma inteligência artificial de alto desempenho, mas também mais confiável, compreensível e controlável. Batizada de Anthropic, essa empresa americana transformaria gradualmente o cenário tecnológico mundial e se tornaria uma das principais concorrentes da OpenAI.

2021 — O nascimento da Anthropic

A Anthropic é fundada por sete antigos colaboradores da OpenAI, entre eles Dario Amodei, Daniela Amodei, Tom Brown, Jack Clark, Jared Kaplan, Sam McCandlish e Christopher Olah. Dario Amodei, ex-vice-presidente responsável pela pesquisa na OpenAI, havia participado especialmente do desenvolvimento dos modelos GPT-2 e GPT-3.

Os fundadores compartilham uma preocupação: à medida que as inteligências artificiais se tornam mais poderosas, seu funcionamento e suas consequências ficam mais difíceis de controlar. A Anthropic adota a categoria jurídica de Public Benefit Corporation, uma forma jurídica americana que permite associar uma atividade comercial a uma missão de interesse público.

2022 — Uma nova filosofia da inteligência artificial

A Anthropic dedica seus primeiros anos à pesquisa científica, especialmente à compreensão do funcionamento interno das redes neurais. Em dezembro de 2022, a empresa apresenta um método chamado Constitutional AI, ou inteligência artificial constitucional.

Essa abordagem consiste em treinar uma inteligência artificial com base em um conjunto de princípios explícitos. O modelo aprende, entre outras coisas, a examinar e corrigir algumas de suas próprias respostas. O objetivo é reduzir comportamentos indesejados e tornar os sistemas mais confiáveis, sem, contudo, garantir a ausência total de erros. Esse método se torna um dos principais diferenciais da Anthropic.

2023 — O nascimento de Claude

Em 14 de março de 2023, a Anthropic apresenta oficialmente Claude, seu assistente conversacional baseado em inteligência artificial generativa. Seu nome faz referência a Claude Shannon, matemático americano considerado um dos fundadores da teoria da informação.

Claude permite redigir textos, analisar documentos, responder a perguntas e auxiliar desenvolvedores em seus trabalhos de informática. Em julho, a Anthropic apresenta Claude 2, uma geração aprimorada, capaz, em particular, de processar documentos extensos.

A empresa também atrai a atenção dos gigantes da tecnologia. A Amazon anuncia um investimento que pode chegar a quatro bilhões de dólares, enquanto o Google se compromete a investir até dois bilhões de dólares. A Anthropic passa a contar com parceiros industriais capazes de fornecer os recursos computacionais necessários ao seu desenvolvimento.

2024 — A emergência de um verdadeiro concorrente

Em 4 de março de 2024, a Anthropic revela Claude 3, uma família de modelos organizada em torno de três versões: Haiku, Sonnet e Opus. Haiku privilegia a rapidez e os custos reduzidos. Sonnet busca um equilíbrio entre desempenho e eficiência. Opus é destinado a tarefas que exigem capacidades mais avançadas.

Em junho, Claude 3.5 Sonnet reforça a posição da empresa, especialmente nas áreas de programação, análise de documentos e raciocínio. Em novembro, a Anthropic apresenta o Model Context Protocol, também chamado de MCP. Esse protocolo aberto facilita a conexão das inteligências artificiais a softwares, bancos de dados e diferentes fontes de informação. Assim, contribui para transformar os assistentes conversacionais em ferramentas capazes de interagir com ambientes profissionais.

No mesmo ano, a Amazon anuncia um investimento adicional de quatro bilhões de dólares, elevando seu compromisso financeiro total a oito bilhões.

2025 — A inteligência artificial se torna uma colaboradora

Em 2025, a Anthropic prossegue suas pesquisas com Claude 3.7 Sonnet e, depois, com a família Claude 4. A empresa também desenvolve Claude Code, uma ferramenta que permite aos desenvolvedores trabalhar com uma inteligência artificial diretamente em seu ambiente computacional.

Claude agora pode examinar um projeto de software, propor modificações, corrigir determinados erros e participar da execução de tarefas complexas. Essa evolução marca uma transição importante. A inteligência artificial deixa de se limitar ao fornecimento de respostas e começa a intervir em processos de trabalho que envolvem várias etapas.

Os investimentos também se aceleraram. Em setembro de 2025, a Anthropic atinge uma avaliação de 183 bilhões de dólares após uma nova rodada de captação de recursos. Em apenas quatro anos, o laboratório de pesquisa se tornou um ator industrial de primeira grandeza.

2026 — Uma ascensão tecnológica e financeira histórica

O ano de 2026 marca uma nova etapa no desenvolvimento da Anthropic. Em fevereiro, a empresa anuncia uma captação de 30 bilhões de dólares. Alguns meses depois, em maio, reúne outros 65 bilhões de dólares, elevando sua avaliação a 965 bilhões de dólares.

No plano tecnológico, a Anthropic prossegue com o desenvolvimento de seus modelos e reforça suas atividades em programação, segurança cibernética, pesquisa científica e agentes inteligentes. Em 9 de novembro, a empresa apresenta Claude Fable 5.2 e Claude Mythos 5.2, dois modelos destinados especialmente a trabalhos técnicos e científicos complexos.

Em 19 de novembro de 2026, a Anthropic estreia na Nasdaq. A operação permite captar 81,3 bilhões de dólares, estabelecendo então um recorde histórico para uma oferta pública inicial. A avaliação da empresa atinge brevemente cerca de 2 000 bilhões de dólares em base totalmente diluída durante sua estreia nos mercados financeiros. Essa abertura de capital simboliza a transformação espetacular de uma jovem empresa científica em uma potência econômica mundial.

A segurança no centro de sua identidade

A Anthropic procura se distinguir pela importância que atribui à segurança da inteligência artificial. Seus pesquisadores trabalham especialmente com a interpretabilidade, uma disciplina que busca compreender melhor os mecanismos internos dos modelos. A empresa também estuda os riscos ligados aos sistemas autônomos, aos comportamentos enganosos e aos usos maliciosos da inteligência artificial.

Entretanto, essa orientação não significa que suas tecnologias estejam livres de riscos. Como outros modelos generativos, Claude pode produzir informações incorretas, apresentar vieses ou cometer erros de análise.

As controvérsias e os desafios

A ascensão da Anthropic é acompanhada de dificuldades jurídicas, econômicas e éticas. A utilização de obras protegidas por direitos autorais para treinar os modelos constitui um tema particularmente controverso. Em julho de 2026, um juiz federal americano aprova um acordo de 1,5 bilhão de dólares no âmbito de uma ação coletiva movida por autores.

A empresa também precisa lidar com os custos consideráveis de sua infraestrutura, as necessidades energéticas de seus sistemas e as tensões relativas a determinados usos governamentais e militares. Sua abertura de capital suscita outra questão: como preservar seus compromissos em matéria de responsabilidade e, ao mesmo tempo, atender às expectativas financeiras de seus acionistas?

A Anthropic diante da concorrência mundial

A Anthropic atua agora em um setor particularmente competitivo. OpenAI, Google DeepMind, Meta, Mistral AI, DeepSeek e outras empresas investem maciçamente no desenvolvimento de novas gerações de inteligência artificial.

A competição já não se baseia apenas na potência dos modelos. Ela também envolve sua confiabilidade, rapidez, custo, capacidade de usar ferramentas e integração nas empresas. Com Claude, a Anthropic busca ocupar um lugar de destaque, especialmente nas áreas de programação, pesquisa e automação das atividades profissionais.

Uma história ainda em construção

Em cinco anos, a Anthropic passou de um jovem laboratório de pesquisa a um gigante tecnológico mundial. Sua trajetória ilustra a aceleração excepcional da indústria de inteligência artificial, bem como as contradições que acompanham essa revolução.

Fundada em torno de preocupações científicas e éticas, a empresa precisa agora conciliar seus compromissos históricos com um crescimento econômico considerável. Seu futuro dependerá tanto de suas inovações tecnológicas quanto de sua capacidade de desenvolver sistemas confiáveis e preservar os princípios que motivaram sua criação. A história da Anthropic está apenas começando.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-18d14111-bf66-4832-9d40-5d3f02d5b294-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='ar';
UPDATE content_translations SET body='## OpenAI: أحد عشر عاماً غيّرت العالم

في 11 ديسمبر 2015، أعلنت منظمة أمريكية لم تكن معروفة بعد لدى عامة الناس عن تأسيسها. ويتجاوز طموحها بكثير طموح شركة تكنولوجيا تقليدية، إذ تسعى إلى تطوير ذكاء اصطناعي قادر على إفادة البشرية جمعاء. وبعد أحد عشر عاماً، أصبحت OpenAI إحدى أكثر المنظمات تأثيراً في القطاع الرقمي. وتحكي قصتها عن ثورة علمية بقدر ما تحكي عن تحول اقتصادي وصناعي ومجتمعي.

## 2015 — ولادة طموح

تأسست OpenAI في سان فرانسيسكو بولاية كاليفورنيا بمبادرة من رواد أعمال ومهندسين وباحثين، من بينهم سام ألتمان وإيلون ماسك وغريغ بروكمان وإيليا سوتسكيفر وأندريه كارباثي وويتشيخ زاريمبا. في ذلك الوقت، كان الذكاء الاصطناعي يتقدم بسرعة، لكنه ظل مقتصراً في الغالب على المختبرات العلمية وشركات التكنولوجيا الكبرى. وأراد المؤسسون تجنب أن تخضع أقوى تقنيات الذكاء الاصطناعي لسيطرة عدد قليل من الجهات الخاصة وحدها. لذلك اتخذت OpenAI في البداية صفة منظمة غير ربحية. وأعلن داعموها عن تعهدات مالية بلغ مجموعها مليار دولار، وهو مبلغ لم يكن يمثل تمويلاً تم تحصيله فوراً. ويتمثل الهدف طويل الأجل في تطوير ذكاء اصطناعي عام، يُعرف أيضاً باسم AGI، قادر على إنجاز مجموعة واسعة من المهام الفكرية.

## 2016-2017 — التجارب الأولى

خلال سنواتها الأولى، ركزت OpenAI جهودها على البحث الأساسي. وطورت المنظمة، على وجه الخصوص، OpenAI Gym، وهي بيئة تتيح للباحثين تدريب أنظمة الذكاء الاصطناعي وتقييمها من خلال التعلم المعزز. وتقوم هذه الطريقة على جعل الآلة تتعلم من تجاربها، عبر مكافأة السلوكيات التي تمكّنها من تحقيق هدف معين. وأجرى الباحثون أيضاً تجارب في الروبوتات وألعاب الفيديو وفهم اللغة. وفي عام 2017، كان لاكتشاف من خارج OpenAI تأثير عميق في أبحاثها، إذ قدم باحثون من Google بنية Transformer. وأصبحت هذه البنية لاحقاً أحد الأسس التقنية لنماذج GPT المستقبلية.

## 2018 — رحيل إيلون ماسك وولادة GPT

في فبراير 2018، غادر إيلون ماسك مجلس إدارة OpenAI. وأسهمت الخلافات بشأن التمويل والحوكمة وتوجه المنظمة لاحقاً في تأجيج النزاع بين الشريكين السابقين. وفي العام نفسه، قدمت OpenAI نموذج GPT-1. ويعني اختصار GPT عبارة Generative Pre-trained Transformer، أي «محوّل توليدي مدرّب مسبقاً». وتقوم الفكرة على تدريب نموذج حاسوبي على كميات كبيرة من النصوص ليتعلم بنى اللغة ويستطيع بعد ذلك أداء مهام لغوية مختلفة. ويضم GPT-1 نحو 117 مليون معلمة. وظلت قدراته متواضعة مقارنة بالأنظمة المعاصرة، لكنه وضع أسس جيل جديد من الذكاء الاصطناعي.

## 2019 — GPT-2 والتحول الاقتصادي

قدمت OpenAI نموذج GPT-2، الذي يضم ما يصل إلى 1.5 مليار معلمة. وأصبح قادراً على إنتاج نصوص أطول وأكثر اتساقاً. وقررت المنظمة في البداية عدم نشر نسخته الأقوى فوراً، مشيرة إلى مخاطر إساءة استخدام التكنولوجيا. وفي الوقت نفسه، واجهت OpenAI مشكلة اقتصادية كبيرة، فتدريب نماذج تتزايد قدراتها باستمرار يتطلب بنية تحتية حاسوبية باهظة التكلفة للغاية. وأنشأت المنظمة عندئذ هيكلاً تجارياً خاضعاً لسيطرة كيانها غير الربحي، مع آلية لوضع سقف للأرباح المخصصة للمستثمرين. وأعلنت Microsoft عن استثمار بقيمة مليار دولار وأصبحت شريكاً استراتيجياً. ومثّل هذا القرار بداية التحول الصناعي لـOpenAI.

## 2020 — GPT-3 يغيّر قواعد اللعبة

في عام 2020، قدمت OpenAI نموذج GPT-3، الذي يضم 175 مليار معلمة. ويمكنه كتابة النصوص وترجمة الوثائق والإجابة عن الأسئلة وإنتاج الشيفرات البرمجية انطلاقاً من تعليمات مصاغة باللغة الطبيعية. وفتحت OpenAI تدريجياً باب الوصول إلى تقنياتها عبر واجهة برمجة تطبيقات API، وهي واجهة تتيح للمطورين دمج نماذجها في برمجياتهم الخاصة. وبدأ الذكاء الاصطناعي التوليدي عندئذ يتحول إلى سوق تجارية حقيقية.

## 2021 — ما بعد النص

وسّعت OpenAI نطاق عملها مع DALL-E، وهو نظام قادر على توليد الصور انطلاقاً من أوصاف مكتوبة. وقدمت المنظمة أيضاً Codex، وهو نموذج متخصص في البرمجة الحاسوبية. وتُظهر هذه الابتكارات أن الذكاء الاصطناعي التوليدي لا يقتصر على الكتابة، إذ يمكنه أن يسهم في الإبداع الفني وتطوير البرمجيات والعديد من المجالات المهنية الأخرى.

## 2022 — ChatGPT، بداية ثورة جماهيرية

في 30 نوفمبر 2022، أطلقت OpenAI تطبيق ChatGPT. وبخلاف النماذج السابقة التي كانت موجهة أساساً إلى الباحثين والمطورين، يقدم ChatGPT واجهة حوارية متاحة لعامة الناس. وأصبح من الممكن التحاور مع ذكاء اصطناعي دون امتلاك معرفة تقنية خاصة. وبات بالإمكان كتابة رسالة أو فهم درس أو تعلم لغة أو برمجة تطبيق أو الحصول على تفسيرات من خلال محادثة بسيطة. وبحسب سام ألتمان، وصل ChatGPT إلى مليون مستخدم في نحو خمسة أيام فقط. وسرّع نجاحه بصورة مفاجئة المنافسة العالمية حول الذكاء الاصطناعي التوليدي.

## 2023 — الصعود العالمي والأزمة الداخلية

في مارس 2023، قدمت OpenAI نموذج GPT-4، وهو أكثر قدرة من سابقاته، لا سيما في المهام المعقدة والاستدلال وتحليل المحتوى. وعززت Microsoft شراكتها مع OpenAI من خلال استثمار يمتد لسنوات بقيمة عدة مليارات من الدولارات. وبدأت الشركات تدمج الذكاء الاصطناعي على نطاق واسع في أنشطتها. وسرّعت Google وMeta وAnthropic وجهات أخرى عمليات التطوير الخاصة بها. لكن خلف هذا النجاح، كانت أزمة كبرى تتشكل. ففي 17 نوفمبر 2023، أعلن مجلس الإدارة إقالة سام ألتمان، مشيراً إلى فقدان الثقة في اتصالاته مع أعضاء المجلس. وأثار القرار صدمة واسعة. وهددت أغلبية كبيرة من الموظفين بمغادرة المنظمة، بينما عرضت Microsoft استقبال ألتمان وعدد من زملائه. وبعد بضعة أيام، عاد سام ألتمان إلى القيادة وأُعيد تشكيل مجلس الإدارة على نطاق واسع. وكشفت هذه الواقعة عن صعوبات حوكمة منظمة يتعين عليها التوفيق بين مهمة تخدم المصلحة العامة واستثمارات هائلة ونمو تجاري سريع.

## 2024 — الذكاء الاصطناعي يصبح متعدد الوسائط

في مايو 2024، قدمت OpenAI نموذج GPT-4o. ويمثل هذا الجيل تطوراً نحو تفاعلات تجمع أنواعاً متعددة من المحتوى، تشمل النص والصورة والصوت. وطورت المنظمة أيضاً Sora، وهو نظام لتوليد الفيديو انطلاقاً من التعليمات. وفي سبتمبر، قدمت OpenAI عائلة نماذجها o1، المصممة لتخصيص مزيد من الموارد للاستدلال قبل إنتاج إجابة. ويتطور الذكاء الاصطناعي تدريجياً من مجرد مولّد للمحتوى إلى أنظمة قادرة على معالجة مشكلات أكثر تعقيداً. وشهدت هذه الفترة أيضاً رحيل عدد من الشخصيات البارزة، من بينهم إيليا سوتسكيفر، المؤسس المشارك والمدير العلمي السابق.

## 2025 — بُعد صناعي جديد

واصلت OpenAI تطوير نماذج الاستدلال الخاصة بها، ولا سيما مع عائلتي o3 وo4-mini. وفي 7 أغسطس 2025، أطلقت المنظمة GPT-5، مواصلة جهودها لتحسين الاستدلال والبرمجة وموثوقية الإجابات. وأصبح الذكاء الاصطناعي أكثر اندماجاً في الشركات والإدارات والتعليم والبحث العلمي. وفي 28 أكتوبر 2025، أعلنت OpenAI أيضاً عن إعادة هيكلة قانونية مهمة. وأصبح اسم الكيان غير الربحي OpenAI Foundation، بينما اتخذ الفرع التجاري صفة شركة ذات منفعة عامة تحت اسم OpenAI Group PBC. واحتفظت المؤسسة بالسيطرة على الهيكل التجاري. غير أن هذا التطور لم ينهِ التساؤلات بشأن التوازن بين مهمة OpenAI التاريخية وطموحاتها الاقتصادية.

## 2026 — نحو أنظمة ذكاء اصطناعي أكثر استقلالية

في عام 2026، تواصل OpenAI تحولها مع عائلة GPT-6. وفي 17 نوفمبر، قدمت المنظمة GPT-6.2 Astra وGPT-6.2 Sol، وهما نموذجان مخصصان خصوصاً للاستدلال والبرمجة والأنشطة المهنية. ولم يعد التطور يقتصر على جودة الإجابات وحدها. فالأنظمة أصبحت تدريجياً قادرة على استخدام الأدوات والعمل على الملفات وتنفيذ مهام حاسوبية والمشاركة في عمليات متعددة الخطوات. ويفتح هذا الانتقال المجال أمام الوكلاء الأذكياء، وهي أنظمة قادرة على إنجاز مهام معينة باستقلالية متزايدة، ضمن قيود وصلاحيات محددة. ومع ذلك، تظل هذه التقنيات غير مثالية. فقد تنتج معلومات خاطئة أو تسيء تفسير التعليمات أو تفشل في بعض المواقف المعقدة.

## أبرز المحطات في تاريخ OpenAI

- **2015:** تأسيس OpenAI.
- **2016:** إطلاق OpenAI Gym.
- **2018:** رحيل إيلون ماسك وتقديم GPT-1.
- **2019:** GPT-2 والشراكة مع Microsoft.
- **2020:** إطلاق GPT-3.
- **2021:** تقديم DALL-E وCodex.
- **2022:** إطلاق ChatGPT.
- **2023:** GPT-4 وأزمة الحوكمة.
- **2024:** GPT-4o وSora ونماذج الاستدلال o1.
- **2025:** GPT-5 وإعادة الهيكلة القانونية.
- **2026:** عائلة GPT-6 وتطوير الوكلاء الأذكياء.

## نجاح يثير تساؤلات

لا يمكن اختزال تاريخ OpenAI في سلسلة من النجاحات التكنولوجية. فالمنظمة تواجه أيضاً تساؤلات كبرى تتعلق بما يلي.

- حماية البيانات الشخصية.
- حقوق النشر وبيانات التدريب.
- تحول سوق العمل.
- استهلاك البنية التحتية للطاقة.
- تركز السلطة التكنولوجية.
- التضليل وموثوقية المحتوى المولّد.
- سلامة الأنظمة المستقلة.

وكثيراً ما يُقارَن طموحها الأولي إلى الانفتاح بالطابع المملوك لعدد من نماذجها المتقدمة. وستكون قدرة OpenAI على معالجة هذه القضايا بأهمية اكتشافاتها العلمية المقبلة نفسها.

## أي مستقبل ينتظر OpenAI؟

يظل الهدف التاريخي لـOpenAI تطوير ذكاء اصطناعي عام يعود بالنفع على البشرية. غير أنه لا يوجد اليوم تعريف مقبول عالمياً للذكاء الاصطناعي العام AGI يتيح تحديد موعد تحقيق هذا الهدف على وجه اليقين. وتشتد المنافسة الدولية. ويتعين على OpenAI الآن التعامل مع منافسين أمريكيين وأوروبيين وآسيويين، من بينهم Google DeepMind وAnthropic وMistral AI وMeta وDeepSeek. وقد تتمثل الثورة المقبلة في أنظمة قادرة على التعاون المستمر مع البشر وتسريع الاكتشافات العلمية وأتمتة جزء من الأنشطة الفكرية. لكن تطويرها سيتعين أن يصاحبه وضع آليات ملائمة للرقابة والشفافية والمساءلة.

## الخلاصة

خلال أحد عشر عاماً، انتقلت OpenAI من مختبر للبحث إلى جهة محورية في التحول الرقمي العالمي. وتوضح مسيرتها السرعة التي يمكن بها لابتكار علمي أن يتحول إلى بنية تحتية اقتصادية وأن يغيّر عادات ملايين الأشخاص جذرياً. ولا تزال قصة OpenAI بعيدة عن نهايتها. وهي تطرح الآن سؤالاً أساسياً، وهو كيف يمكن ضمان أن يخدم تقدم الذكاء الاصطناعي المجتمع بأسره على نحو مستدام؟

*هيئة تحرير TAMUSNI — التكنولوجيا والعلوم والمستقبل.* *11 ديسمبر 2026.*',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='ar' AND body='## OpenAI: أحد عشر عاماً غيّرت العالم

في 11 ديسمبر 2015، أعلنت منظمة أمريكية لم تكن معروفة بعد لدى عامة الناس عن تأسيسها. ويتجاوز طموحها بكثير طموح شركة تكنولوجيا تقليدية، إذ تسعى إلى تطوير ذكاء اصطناعي قادر على إفادة البشرية جمعاء. وبعد أحد عشر عاماً، أصبحت OpenAI إحدى أكثر المنظمات تأثيراً في القطاع الرقمي. وتحكي قصتها عن ثورة علمية بقدر ما تحكي عن تحول اقتصادي وصناعي ومجتمعي.

## 2015 — ولادة طموح

تأسست OpenAI في سان فرانسيسكو بولاية كاليفورنيا بمبادرة من رواد أعمال ومهندسين وباحثين، من بينهم سام ألتمان وإيلون ماسك وغريغ بروكمان وإيليا سوتسكيفر وأندريه كارباثي وويتشيخ زاريمبا. في ذلك الوقت، كان الذكاء الاصطناعي يتقدم بسرعة، لكنه ظل مقتصراً في الغالب على المختبرات العلمية وشركات التكنولوجيا الكبرى. وأراد المؤسسون تجنب أن تخضع أقوى تقنيات الذكاء الاصطناعي لسيطرة عدد قليل من الجهات الخاصة وحدها. لذلك اتخذت OpenAI في البداية صفة منظمة غير ربحية. وأعلن داعموها عن تعهدات مالية بلغ مجموعها مليار دولار، وهو مبلغ لم يكن يمثل تمويلاً تم تحصيله فوراً. ويتمثل الهدف طويل الأجل في تطوير ذكاء اصطناعي عام، يُعرف أيضاً باسم AGI، قادر على إنجاز مجموعة واسعة من المهام الفكرية.

## 2016-2017 — التجارب الأولى

خلال سنواتها الأولى، ركزت OpenAI جهودها على البحث الأساسي. وطورت المنظمة، على وجه الخصوص، OpenAI Gym، وهي بيئة تتيح للباحثين تدريب أنظمة الذكاء الاصطناعي وتقييمها من خلال التعلم المعزز. وتقوم هذه الطريقة على جعل الآلة تتعلم من تجاربها، عبر مكافأة السلوكيات التي تمكّنها من تحقيق هدف معين. وأجرى الباحثون أيضاً تجارب في الروبوتات وألعاب الفيديو وفهم اللغة. وفي عام 2017، كان لاكتشاف من خارج OpenAI تأثير عميق في أبحاثها، إذ قدم باحثون من Google بنية Transformer. وأصبحت هذه البنية لاحقاً أحد الأسس التقنية لنماذج GPT المستقبلية.

## 2018 — رحيل إيلون ماسك وولادة GPT

في فبراير 2018، غادر إيلون ماسك مجلس إدارة OpenAI. وأسهمت الخلافات بشأن التمويل والحوكمة وتوجه المنظمة لاحقاً في تأجيج النزاع بين الشريكين السابقين. وفي العام نفسه، قدمت OpenAI نموذج GPT-1. ويعني اختصار GPT عبارة Generative Pre-trained Transformer، أي «محوّل توليدي مدرّب مسبقاً». وتقوم الفكرة على تدريب نموذج حاسوبي على كميات كبيرة من النصوص ليتعلم بنى اللغة ويستطيع بعد ذلك أداء مهام لغوية مختلفة. ويضم GPT-1 نحو 117 مليون معلمة. وظلت قدراته متواضعة مقارنة بالأنظمة المعاصرة، لكنه وضع أسس جيل جديد من الذكاء الاصطناعي.

## 2019 — GPT-2 والتحول الاقتصادي

قدمت OpenAI نموذج GPT-2، الذي يضم ما يصل إلى 1.5 مليار معلمة. وأصبح قادراً على إنتاج نصوص أطول وأكثر اتساقاً. وقررت المنظمة في البداية عدم نشر نسخته الأقوى فوراً، مشيرة إلى مخاطر إساءة استخدام التكنولوجيا. وفي الوقت نفسه، واجهت OpenAI مشكلة اقتصادية كبيرة، فتدريب نماذج تتزايد قدراتها باستمرار يتطلب بنية تحتية حاسوبية باهظة التكلفة للغاية. وأنشأت المنظمة عندئذ هيكلاً تجارياً خاضعاً لسيطرة كيانها غير الربحي، مع آلية لوضع سقف للأرباح المخصصة للمستثمرين. وأعلنت Microsoft عن استثمار بقيمة مليار دولار وأصبحت شريكاً استراتيجياً. ومثّل هذا القرار بداية التحول الصناعي لـOpenAI.

## 2020 — GPT-3 يغيّر قواعد اللعبة

في عام 2020، قدمت OpenAI نموذج GPT-3، الذي يضم 175 مليار معلمة. ويمكنه كتابة النصوص وترجمة الوثائق والإجابة عن الأسئلة وإنتاج الشيفرات البرمجية انطلاقاً من تعليمات مصاغة باللغة الطبيعية. وفتحت OpenAI تدريجياً باب الوصول إلى تقنياتها عبر واجهة برمجة تطبيقات API، وهي واجهة تتيح للمطورين دمج نماذجها في برمجياتهم الخاصة. وبدأ الذكاء الاصطناعي التوليدي عندئذ يتحول إلى سوق تجارية حقيقية.

## 2021 — ما بعد النص

وسّعت OpenAI نطاق عملها مع DALL-E، وهو نظام قادر على توليد الصور انطلاقاً من أوصاف مكتوبة. وقدمت المنظمة أيضاً Codex، وهو نموذج متخصص في البرمجة الحاسوبية. وتُظهر هذه الابتكارات أن الذكاء الاصطناعي التوليدي لا يقتصر على الكتابة، إذ يمكنه أن يسهم في الإبداع الفني وتطوير البرمجيات والعديد من المجالات المهنية الأخرى.

## 2022 — ChatGPT، بداية ثورة جماهيرية

في 30 نوفمبر 2022، أطلقت OpenAI تطبيق ChatGPT. وبخلاف النماذج السابقة التي كانت موجهة أساساً إلى الباحثين والمطورين، يقدم ChatGPT واجهة حوارية متاحة لعامة الناس. وأصبح من الممكن التحاور مع ذكاء اصطناعي دون امتلاك معرفة تقنية خاصة. وبات بالإمكان كتابة رسالة أو فهم درس أو تعلم لغة أو برمجة تطبيق أو الحصول على تفسيرات من خلال محادثة بسيطة. وبحسب سام ألتمان، وصل ChatGPT إلى مليون مستخدم في نحو خمسة أيام فقط. وسرّع نجاحه بصورة مفاجئة المنافسة العالمية حول الذكاء الاصطناعي التوليدي.

## 2023 — الصعود العالمي والأزمة الداخلية

في مارس 2023، قدمت OpenAI نموذج GPT-4، وهو أكثر قدرة من سابقاته، لا سيما في المهام المعقدة والاستدلال وتحليل المحتوى. وعززت Microsoft شراكتها مع OpenAI من خلال استثمار يمتد لسنوات بقيمة عدة مليارات من الدولارات. وبدأت الشركات تدمج الذكاء الاصطناعي على نطاق واسع في أنشطتها. وسرّعت Google وMeta وAnthropic وجهات أخرى عمليات التطوير الخاصة بها. لكن خلف هذا النجاح، كانت أزمة كبرى تتشكل. ففي 17 نوفمبر 2023، أعلن مجلس الإدارة إقالة سام ألتمان، مشيراً إلى فقدان الثقة في اتصالاته مع أعضاء المجلس. وأثار القرار صدمة واسعة. وهددت أغلبية كبيرة من الموظفين بمغادرة المنظمة، بينما عرضت Microsoft استقبال ألتمان وعدد من زملائه. وبعد بضعة أيام، عاد سام ألتمان إلى القيادة وأُعيد تشكيل مجلس الإدارة على نطاق واسع. وكشفت هذه الواقعة عن صعوبات حوكمة منظمة يتعين عليها التوفيق بين مهمة تخدم المصلحة العامة واستثمارات هائلة ونمو تجاري سريع.

## 2024 — الذكاء الاصطناعي يصبح متعدد الوسائط

في مايو 2024، قدمت OpenAI نموذج GPT-4o. ويمثل هذا الجيل تطوراً نحو تفاعلات تجمع أنواعاً متعددة من المحتوى، تشمل النص والصورة والصوت. وطورت المنظمة أيضاً Sora، وهو نظام لتوليد الفيديو انطلاقاً من التعليمات. وفي سبتمبر، قدمت OpenAI عائلة نماذجها o1، المصممة لتخصيص مزيد من الموارد للاستدلال قبل إنتاج إجابة. ويتطور الذكاء الاصطناعي تدريجياً من مجرد مولّد للمحتوى إلى أنظمة قادرة على معالجة مشكلات أكثر تعقيداً. وشهدت هذه الفترة أيضاً رحيل عدد من الشخصيات البارزة، من بينهم إيليا سوتسكيفر، المؤسس المشارك والمدير العلمي السابق.

## 2025 — بُعد صناعي جديد

واصلت OpenAI تطوير نماذج الاستدلال الخاصة بها، ولا سيما مع عائلتي o3 وo4-mini. وفي 7 أغسطس 2025، أطلقت المنظمة GPT-5، مواصلة جهودها لتحسين الاستدلال والبرمجة وموثوقية الإجابات. وأصبح الذكاء الاصطناعي أكثر اندماجاً في الشركات والإدارات والتعليم والبحث العلمي. وفي 28 أكتوبر 2025، أعلنت OpenAI أيضاً عن إعادة هيكلة قانونية مهمة. وأصبح اسم الكيان غير الربحي OpenAI Foundation، بينما اتخذ الفرع التجاري صفة شركة ذات منفعة عامة تحت اسم OpenAI Group PBC. واحتفظت المؤسسة بالسيطرة على الهيكل التجاري. غير أن هذا التطور لم ينهِ التساؤلات بشأن التوازن بين مهمة OpenAI التاريخية وطموحاتها الاقتصادية.

## 2026 — نحو أنظمة ذكاء اصطناعي أكثر استقلالية

في عام 2026، تواصل OpenAI تحولها مع عائلة GPT-6. وفي 17 نوفمبر، قدمت المنظمة GPT-6.2 Astra وGPT-6.2 Sol، وهما نموذجان مخصصان خصوصاً للاستدلال والبرمجة والأنشطة المهنية. ولم يعد التطور يقتصر على جودة الإجابات وحدها. فالأنظمة أصبحت تدريجياً قادرة على استخدام الأدوات والعمل على الملفات وتنفيذ مهام حاسوبية والمشاركة في عمليات متعددة الخطوات. ويفتح هذا الانتقال المجال أمام الوكلاء الأذكياء، وهي أنظمة قادرة على إنجاز مهام معينة باستقلالية متزايدة، ضمن قيود وصلاحيات محددة. ومع ذلك، تظل هذه التقنيات غير مثالية. فقد تنتج معلومات خاطئة أو تسيء تفسير التعليمات أو تفشل في بعض المواقف المعقدة.

## أبرز المحطات في تاريخ OpenAI

- **2015:** تأسيس OpenAI.
- **2016:** إطلاق OpenAI Gym.
- **2018:** رحيل إيلون ماسك وتقديم GPT-1.
- **2019:** GPT-2 والشراكة مع Microsoft.
- **2020:** إطلاق GPT-3.
- **2021:** تقديم DALL-E وCodex.
- **2022:** إطلاق ChatGPT.
- **2023:** GPT-4 وأزمة الحوكمة.
- **2024:** GPT-4o وSora ونماذج الاستدلال o1.
- **2025:** GPT-5 وإعادة الهيكلة القانونية.
- **2026:** عائلة GPT-6 وتطوير الوكلاء الأذكياء.

## نجاح يثير تساؤلات

لا يمكن اختزال تاريخ OpenAI في سلسلة من النجاحات التكنولوجية. فالمنظمة تواجه أيضاً تساؤلات كبرى تتعلق بما يلي.

- حماية البيانات الشخصية.
- حقوق النشر وبيانات التدريب.
- تحول سوق العمل.
- استهلاك البنية التحتية للطاقة.
- تركز السلطة التكنولوجية.
- التضليل وموثوقية المحتوى المولّد.
- سلامة الأنظمة المستقلة.

وكثيراً ما يُقارَن طموحها الأولي إلى الانفتاح بالطابع المملوك لعدد من نماذجها المتقدمة. وستكون قدرة OpenAI على معالجة هذه القضايا بأهمية اكتشافاتها العلمية المقبلة نفسها.

## أي مستقبل ينتظر OpenAI؟

يظل الهدف التاريخي لـOpenAI تطوير ذكاء اصطناعي عام يعود بالنفع على البشرية. غير أنه لا يوجد اليوم تعريف مقبول عالمياً للذكاء الاصطناعي العام AGI يتيح تحديد موعد تحقيق هذا الهدف على وجه اليقين. وتشتد المنافسة الدولية. ويتعين على OpenAI الآن التعامل مع منافسين أمريكيين وأوروبيين وآسيويين، من بينهم Google DeepMind وAnthropic وMistral AI وMeta وDeepSeek. وقد تتمثل الثورة المقبلة في أنظمة قادرة على التعاون المستمر مع البشر وتسريع الاكتشافات العلمية وأتمتة جزء من الأنشطة الفكرية. لكن تطويرها سيتعين أن يصاحبه وضع آليات ملائمة للرقابة والشفافية والمساءلة.

## الخلاصة

خلال أحد عشر عاماً، انتقلت OpenAI من مختبر للبحث إلى جهة محورية في التحول الرقمي العالمي. وتوضح مسيرتها السرعة التي يمكن بها لابتكار علمي أن يتحول إلى بنية تحتية اقتصادية وأن يغيّر عادات ملايين الأشخاص جذرياً. ولا تزال قصة OpenAI بعيدة عن نهايتها. وهي تطرح الآن سؤالاً أساسياً، كيف يمكن ضمان أن يخدم تقدم الذكاء الاصطناعي المجتمع بأسره على نحو مستدام؟

*هيئة تحرير TAMUSNI — التكنولوجيا والعلوم والمستقبل.* *11 ديسمبر 2026.*';
UPDATE content_translations SET summary='تأسست OpenAI عام 2015 على يد سام ألتمان وإيلون ماسك وعدد من الباحثين ورواد الأعمال، وكان طموحها تطوير ذكاء اصطناعي يعود بالنفع على البشرية. ومن نماذج GPT الأولى إلى الإطلاق الثوري لـChatGPT في عام 2022، أصبحت المنظمة جهة فاعلة رئيسية في الابتكار العالمي. ويجسد تاريخها، الحافل بالتقدم العلمي والاستثمارات الضخمة والأزمات الداخلية والمنافسة المتزايدة، تحول الذكاء الاصطناعي إلى تكنولوجيا لا غنى عنها، مع إثارة أسئلة اقتصادية وأخلاقية ومجتمعية مهمة.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='ar' AND summary='تأسست OpenAI عام 2015 على يد سام ألتمان وإيلون ماسك وعدد من الباحثين ورواد الأعمال، وكان طموحها تطوير ذكاء اصطناعي يعود بالنفع على البشرية. ومن نماذج GPT الأولى إلى الإطلاق الثوري لـChatGPT في عام 2022، أصبحت المنظمة جهة فاعلة رئيسية في الابتكار العالمي. ويجسد تاريخها، الذي حافل بالتقدم العلمي والاستثمارات الضخمة والأزمات الداخلية والمنافسة المتزايدة، تحول الذكاء الاصطناعي إلى تكنولوجيا لا غنى عنها، مع إثارة أسئلة اقتصادية وأخلاقية ومجتمعية مهمة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-18d14111-bf66-4832-9d40-5d3f02d5b294-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='en';
UPDATE content_translations SET body='## OpenAI: Eleven years that changed the world

On December 11, 2015, an American organization still unknown to the general public announced its creation. Its ambition went far beyond that of a traditional technology company, seeking to develop artificial intelligence capable of benefiting all of humanity. Eleven years later, OpenAI has become one of the most influential organizations in the digital sector. Its story is as much about a scientific revolution as it is about an economic, industrial and societal transformation.

## 2015 — The birth of an ambition

OpenAI was founded in San Francisco, California, at the initiative of entrepreneurs, engineers and researchers including Sam Altman, Elon Musk, Greg Brockman, Ilya Sutskever, Andrej Karpathy and Wojciech Zaremba. At the time, artificial intelligence was advancing rapidly but remained largely confined to scientific laboratories and major technology companies. The founders wanted to prevent the most powerful AI technologies from being controlled exclusively by a handful of private players. OpenAI therefore initially adopted the status of a nonprofit organization. Its backers announced financial commitments totaling one billion dollars, a sum that did not, however, represent funding received immediately. The long-term goal is to develop artificial general intelligence, also known as AGI, capable of performing a wide variety of intellectual tasks.

## 2016-2017 — The first experiments

During its early years, OpenAI focused its efforts on fundamental research. In particular, the organization developed OpenAI Gym, an environment that allows researchers to train and evaluate artificial intelligence systems through reinforcement learning. This method involves enabling a machine to learn from its experiences by rewarding behaviors that allow it to achieve a goal. Researchers also experimented with robotics, video games and language understanding. In 2017, a breakthrough outside OpenAI would profoundly influence its research when Google researchers presented the Transformer architecture. It would become one of the technical foundations of future GPT models.

## 2018 — Elon Musk’s departure and the birth of GPT

In February 2018, Elon Musk left OpenAI’s board of directors. Disagreements over funding, governance and the organization’s direction would subsequently contribute to conflict between the former partners. That same year, OpenAI introduced GPT-1. GPT stands for Generative Pre-trained Transformer. The principle is to train a computer model on large quantities of text so that it learns the structures of language and can then perform various linguistic tasks. GPT-1 has 117 million parameters. Its capabilities remain modest compared with contemporary systems, but it laid the foundations for a new generation of artificial intelligence.

## 2019 — GPT-2 and the economic turning point

OpenAI introduced GPT-2, a model with up to 1.5 billion parameters. It became capable of producing longer, more coherent texts. The organization initially chose not to release its most powerful version immediately, citing the risks of misuse of the technology. At the same time, OpenAI faced a major economic problem. Training increasingly capable models requires extremely expensive computing infrastructure. The organization then created a commercial structure under the control of its nonprofit entity, with a mechanism to cap profits allocated to investors. Microsoft announced a one-billion-dollar investment and became a strategic partner. This decision marked the beginning of OpenAI’s industrial transformation.

## 2020 — GPT-3 changes the rules of the game

In 2020, OpenAI introduced GPT-3, a model with 175 billion parameters. It can write texts, translate documents, answer questions and produce computer code from instructions formulated in natural language. OpenAI gradually opened access to its technologies through an API, an interface that allows developers to integrate its models into their own software. Generative artificial intelligence was then beginning to emerge as a genuine commercial market.

## 2021 — Beyond text

OpenAI broadened its scope with DALL-E, a system capable of generating images from written descriptions. The organization also introduced Codex, a model specializing in computer programming. These innovations demonstrate that generative artificial intelligence extends beyond writing. It can play a role in artistic creation, software development and many other professional fields.

## 2022 — ChatGPT, the beginning of a popular revolution

On November 30, 2022, OpenAI launched ChatGPT. Unlike previous models, which were primarily intended for researchers and developers, ChatGPT offers a conversational interface accessible to the general public. It became possible to converse with artificial intelligence without any particular technical knowledge. Writing a letter, understanding a lesson, learning a language, programming an application or obtaining explanations could all be accomplished through a simple conversation. According to Sam Altman, ChatGPT reached one million users in only about five days. Its success abruptly accelerated global competition around generative artificial intelligence.

## 2023 — Global ascent and internal crisis

In March 2023, OpenAI introduced GPT-4, a more capable model than its predecessors, particularly in complex tasks, reasoning and content analysis. Microsoft strengthened its partnership with OpenAI through a multiyear investment worth several billion dollars. Companies began integrating artificial intelligence into their operations on a massive scale. Google, Meta, Anthropic and other players accelerated their own developments. But behind this success, a major crisis was brewing. On November 17, 2023, the board announced the dismissal of Sam Altman, citing a loss of confidence in his communications with directors. The decision sent shockwaves through the organization. A large majority of employees threatened to leave, while Microsoft offered to take in Altman and several of his colleagues. A few days later, Sam Altman returned to leadership and the board was substantially reshuffled. The episode revealed the governance difficulties of an organization that must reconcile a public-interest mission, considerable investments and rapid commercial growth.

## 2024 — Artificial intelligence becomes multimodal

In May 2024, OpenAI introduced GPT-4o. This generation marked a shift toward interactions combining several types of content, including text, images and audio. The organization also developed Sora, a system for generating video from instructions. In September, OpenAI introduced its o1 family of models, designed to devote more resources to reasoning before producing an answer. Artificial intelligence is gradually evolving from a simple content generator toward systems capable of tackling more complex problems. This period was also marked by the departure of several prominent figures, including Ilya Sutskever, co-founder and former chief scientist.

## 2025 — A new industrial dimension

OpenAI continued developing its reasoning models, notably with the o3 and o4-mini families. On August 7, 2025, the organization launched GPT-5, continuing its efforts to improve reasoning, programming and the reliability of answers. Artificial intelligence became more deeply integrated into businesses, public administrations, education and scientific research. On October 28, 2025, OpenAI also announced a major legal restructuring. The nonprofit entity became OpenAI Foundation, while the commercial arm adopted the status of a public benefit corporation under the name OpenAI Group PBC. The foundation retained control of the commercial structure. This development, however, did not put an end to questions about the balance between OpenAI’s historic mission and its economic ambitions.

## 2026 — Toward more autonomous artificial intelligence systems

In 2026, OpenAI continues its transformation with the GPT-6 family. On November 17, the organization introduced GPT-6.2 Astra and GPT-6.2 Sol, two models intended particularly for reasoning, programming and professional activities. The evolution no longer concerns the quality of answers alone. AI systems are gradually becoming capable of using tools, working on files, executing computing tasks and participating in multistep processes. This transition opens the way for intelligent agents, systems capable of carrying out certain missions with increasing autonomy, under defined constraints and permissions. Nevertheless, these technologies remain imperfect. They can produce inaccurate information, misinterpret instructions or fail in certain complex situations.

## Key dates in OpenAI’s history

- **2015:** Creation of OpenAI.
- **2016:** Launch of OpenAI Gym.
- **2018:** Elon Musk’s departure and introduction of GPT-1.
- **2019:** GPT-2 and partnership with Microsoft.
- **2020:** Launch of GPT-3.
- **2021:** Introduction of DALL-E and Codex.
- **2022:** Launch of ChatGPT.
- **2023:** GPT-4 and governance crisis.
- **2024:** GPT-4o, Sora and o1 reasoning models.
- **2025:** GPT-5 and legal restructuring.
- **2026:** GPT-6 family and development of intelligent agents.

## A success that raises questions

OpenAI’s history cannot be reduced to a succession of technological successes. The organization also faces major questions concerning:

- Personal data protection.
- Copyright and training data.
- The transformation of the labor market.
- The energy consumption of infrastructure.
- The concentration of technological power.
- Disinformation and the reliability of generated content.
- The safety of autonomous systems.

Its initial ambition of openness is also frequently confronted with the proprietary nature of many advanced models. OpenAI’s ability to address these issues will be just as important as its next scientific discoveries.

## What future for OpenAI?

OpenAI’s historic goal remains the development of artificial general intelligence that benefits humanity. However, no universally accepted definition of AGI currently makes it possible to establish with certainty when that goal will be reached. International competition is intensifying. OpenAI must now contend with American, European and Asian competitors, including Google DeepMind, Anthropic, Mistral AI, Meta and DeepSeek. The next revolution could lie in systems capable of sustained collaboration with humans, accelerating scientific discoveries and automating part of intellectual activity. Their development, however, will need to be accompanied by appropriate mechanisms for oversight, transparency and accountability.

## Conclusion

In eleven years, OpenAI has grown from a research laboratory into a central player in global digital transformation. Its trajectory illustrates how quickly a scientific innovation can become economic infrastructure and radically change the habits of millions of people. OpenAI’s story is still far from over. It now poses a fundamental question: how can the advancement of artificial intelligence be made to serve society as a whole on a lasting basis?

*The TAMUSNI editorial team — Technology, Science & Future.* *December 11, 2026.*',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='en' AND body='## OpenAI: Eleven years that changed the world

On December 11, 2015, an American organization still unknown to the general public announced its creation. Its ambition went far beyond that of a traditional technology company, seeking to develop artificial intelligence capable of benefiting all of humanity. Eleven years later, OpenAI has become one of the most influential organizations in the digital sector. Its story is as much about a scientific revolution as it is about an economic, industrial and societal transformation.

## 2015 — The birth of an ambition

OpenAI was founded in San Francisco, California, at the initiative of entrepreneurs, engineers and researchers including Sam Altman, Elon Musk, Greg Brockman, Ilya Sutskever, Andrej Karpathy and Wojciech Zaremba. At the time, artificial intelligence was advancing rapidly but remained largely confined to scientific laboratories and major technology companies. The founders wanted to prevent the most powerful AI technologies from being controlled exclusively by a handful of private players. OpenAI therefore initially adopted the status of a nonprofit organization. Its backers announced financial commitments totaling one billion dollars, a sum that did not, however, represent funding received immediately. The long-term goal is to develop artificial general intelligence, also known as AGI, capable of performing a wide variety of intellectual tasks.

## 2016-2017 — The first experiments

During its early years, OpenAI focused its efforts on fundamental research. In particular, the organization developed OpenAI Gym, an environment that allows researchers to train and evaluate artificial intelligence systems through reinforcement learning. This method involves enabling a machine to learn from its experiences by rewarding behaviors that allow it to achieve a goal. Researchers also experimented with robotics, video games and language understanding. In 2017, a breakthrough outside OpenAI would profoundly influence its research when Google researchers presented the Transformer architecture. It would become one of the technical foundations of future GPT models.

## 2018 — Elon Musk’s departure and the birth of GPT

In February 2018, Elon Musk left OpenAI’s board of directors. Disagreements over funding, governance and the organization’s direction would subsequently contribute to conflict between the former partners. That same year, OpenAI introduced GPT-1. GPT stands for Generative Pre-trained Transformer. The principle is to train a computer model on large quantities of text so that it learns the structures of language and can then perform various linguistic tasks. GPT-1 has 117 million parameters. Its capabilities remain modest compared with contemporary systems, but it laid the foundations for a new generation of artificial intelligence.

## 2019 — GPT-2 and the economic turning point

OpenAI introduced GPT-2, a model with up to 1.5 billion parameters. It became capable of producing longer, more coherent texts. The organization initially chose not to release its most powerful version immediately, citing the risks of misuse of the technology. At the same time, OpenAI faced a major economic problem. Training increasingly capable models requires extremely expensive computing infrastructure. The organization then created a commercial structure under the control of its nonprofit entity, with a mechanism to cap profits allocated to investors. Microsoft announced a one-billion-dollar investment and became a strategic partner. This decision marked the beginning of OpenAI’s industrial transformation.

## 2020 — GPT-3 changes the rules of the game

In 2020, OpenAI introduced GPT-3, a model with 175 billion parameters. It can write texts, translate documents, answer questions and produce computer code from instructions formulated in natural language. OpenAI gradually opened access to its technologies through an API, an interface that allows developers to integrate its models into their own software. Generative artificial intelligence was then beginning to emerge as a genuine commercial market.

## 2021 — Beyond text

OpenAI broadened its scope with DALL-E, a system capable of generating images from written descriptions. The organization also introduced Codex, a model specializing in computer programming. These innovations demonstrate that generative artificial intelligence extends beyond writing. It can play a role in artistic creation, software development and many other professional fields.

## 2022 — ChatGPT, the beginning of a popular revolution

On November 30, 2022, OpenAI launched ChatGPT. Unlike previous models, which were primarily intended for researchers and developers, ChatGPT offers a conversational interface accessible to the general public. It became possible to converse with artificial intelligence without any particular technical knowledge. Writing a letter, understanding a lesson, learning a language, programming an application or obtaining explanations could all be accomplished through a simple conversation. According to Sam Altman, ChatGPT reached one million users in only about five days. Its success abruptly accelerated global competition around generative artificial intelligence.

## 2023 — Global ascent and internal crisis

In March 2023, OpenAI introduced GPT-4, a more capable model than its predecessors, particularly in complex tasks, reasoning and content analysis. Microsoft strengthened its partnership with OpenAI through a multiyear investment worth several billion dollars. Companies began integrating artificial intelligence into their operations on a massive scale. Google, Meta, Anthropic and other players accelerated their own developments. But behind this success, a major crisis was brewing. On November 17, 2023, the board announced the dismissal of Sam Altman, citing a loss of confidence in his communications with directors. The decision sent shockwaves through the organization. A large majority of employees threatened to leave, while Microsoft offered to take in Altman and several of his colleagues. A few days later, Sam Altman returned to leadership and the board was substantially reshuffled. The episode revealed the governance difficulties of an organization that must reconcile a public-interest mission, considerable investments and rapid commercial growth.

## 2024 — Artificial intelligence becomes multimodal

In May 2024, OpenAI introduced GPT-4o. This generation marked a shift toward interactions combining several types of content, including text, images and audio. The organization also developed Sora, a system for generating video from instructions. In September, OpenAI introduced its o1 family of models, designed to devote more resources to reasoning before producing an answer. Artificial intelligence is gradually evolving from a simple content generator toward systems capable of tackling more complex problems. This period was also marked by the departure of several prominent figures, including Ilya Sutskever, co-founder and former chief scientist.

## 2025 — A new industrial dimension

OpenAI continued developing its reasoning models, notably with the o3 and o4-mini families. On August 7, 2025, the organization launched GPT-5, continuing its efforts to improve reasoning, programming and the reliability of answers. Artificial intelligence became more deeply integrated into businesses, public administrations, education and scientific research. On October 28, 2025, OpenAI also announced a major legal restructuring. The nonprofit entity became OpenAI Foundation, while the commercial arm adopted the status of a public benefit corporation under the name OpenAI Group PBC. The foundation retained control of the commercial structure. This development, however, did not put an end to questions about the balance between OpenAI’s historic mission and its economic ambitions.

## 2026 — Toward more autonomous artificial intelligence systems

In 2026, OpenAI continues its transformation with the GPT-6 family. On November 17, the organization introduced GPT-6.2 Astra and GPT-6.2 Sol, two models intended particularly for reasoning, programming and professional activities. The evolution no longer concerns the quality of answers alone. AI systems are gradually becoming capable of using tools, working on files, executing computing tasks and participating in multistep processes. This transition opens the way for intelligent agents, systems capable of carrying out certain missions with increasing autonomy, under defined constraints and permissions. Nevertheless, these technologies remain imperfect. They can produce inaccurate information, misinterpret instructions or fail in certain complex situations.

## Key dates in OpenAI’s history

- **2015:** Creation of OpenAI.
- **2016:** Launch of OpenAI Gym.
- **2018:** Elon Musk’s departure and introduction of GPT-1.
- **2019:** GPT-2 and partnership with Microsoft.
- **2020:** Launch of GPT-3.
- **2021:** Introduction of DALL-E and Codex.
- **2022:** Launch of ChatGPT.
- **2023:** GPT-4 and governance crisis.
- **2024:** GPT-4o, Sora and o1 reasoning models.
- **2025:** GPT-5 and legal restructuring.
- **2026:** GPT-6 family and development of intelligent agents.

## A success that raises questions

OpenAI’s history cannot be reduced to a succession of technological successes. The organization also faces major questions concerning

- Personal data protection.
- Copyright and training data.
- The transformation of the labor market.
- The energy consumption of infrastructure.
- The concentration of technological power.
- Disinformation and the reliability of generated content.
- The safety of autonomous systems.

Its initial ambition of openness is also frequently confronted with the proprietary nature of many advanced models. OpenAI’s ability to address these issues will be just as important as its next scientific discoveries.

## What future for OpenAI?

OpenAI’s historic goal remains the development of artificial general intelligence that benefits humanity. However, no universally accepted definition of AGI currently makes it possible to establish with certainty when that goal will be reached. International competition is intensifying. OpenAI must now contend with American, European and Asian competitors, including Google DeepMind, Anthropic, Mistral AI, Meta and DeepSeek. The next revolution could lie in systems capable of sustained collaboration with humans, accelerating scientific discoveries and automating part of intellectual activity. Their development, however, will need to be accompanied by appropriate mechanisms for oversight, transparency and accountability.

## Conclusion

In eleven years, OpenAI has grown from a research laboratory into a central player in global digital transformation. Its trajectory illustrates how quickly a scientific innovation can become economic infrastructure and radically change the habits of millions of people. OpenAI’s story is still far from over. It now poses a fundamental question, how can the advancement of artificial intelligence be made to serve society as a whole on a lasting basis?

*The TAMUSNI editorial team — Technology, Science & Future.* *December 11, 2026.*';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-18d14111-bf66-4832-9d40-5d3f02d5b294-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='es';
UPDATE content_translations_extra SET body='## OpenAI: once años que cambiaron el mundo

El 11 de diciembre de 2015, una organización estadounidense aún desconocida para el gran público anunció su creación. Su ambición supera con creces la de una empresa tecnológica tradicional, pues busca desarrollar una inteligencia artificial capaz de beneficiar a toda la humanidad. Once años después, OpenAI se ha convertido en una de las organizaciones más influyentes del sector digital. Su historia habla tanto de una revolución científica como de una transformación económica, industrial y social.

## 2015 — El nacimiento de una ambición

OpenAI nació en San Francisco, California, por iniciativa de empresarios, ingenieros e investigadores entre los que figuran Sam Altman, Elon Musk, Greg Brockman, Ilya Sutskever, Andrej Karpathy y Wojciech Zaremba. En aquella época, la inteligencia artificial avanzaba rápidamente, pero seguía circunscrita principalmente a los laboratorios científicos y las grandes empresas tecnológicas. Los fundadores querían evitar que las tecnologías de inteligencia artificial más potentes quedaran bajo el control exclusivo de unos pocos actores privados. Por ello, OpenAI adoptó inicialmente la condición de organización sin fines de lucro. Sus patrocinadores anunciaron compromisos financieros por un total de mil millones de dólares, una suma que, sin embargo, no correspondía a financiación recibida de inmediato. El objetivo a largo plazo es desarrollar una inteligencia artificial general, también denominada AGI, capaz de realizar una gran diversidad de tareas intelectuales.

## 2016-2017 — Los primeros experimentos

Durante sus primeros años, OpenAI concentró sus esfuerzos en la investigación fundamental. Entre otras iniciativas, la organización desarrolló OpenAI Gym, un entorno que permite a los investigadores entrenar y evaluar inteligencias artificiales mediante el aprendizaje por refuerzo. Este método consiste en hacer que una máquina aprenda a través de sus experiencias, recompensando los comportamientos que le permiten alcanzar un objetivo. Los investigadores también experimentaron con la robótica, los videojuegos y la comprensión del lenguaje. En 2017, un avance externo a OpenAI influiría profundamente en sus investigaciones, cuando investigadores de Google presentaron la arquitectura Transformer. Esta se convertiría en uno de los fundamentos técnicos de los futuros modelos GPT.

## 2018 — La salida de Elon Musk y el nacimiento de GPT

En febrero de 2018, Elon Musk abandonó el consejo de administración de OpenAI. Las divergencias sobre la financiación, la gobernanza y la orientación de la organización contribuirían posteriormente a enfrentar a los antiguos socios. Ese mismo año, OpenAI presentó GPT-1. GPT significa Generative Pre-trained Transformer, es decir, «transformador generativo preentrenado». El principio consiste en entrenar un modelo informático con grandes cantidades de textos para que aprenda las estructuras del lenguaje y pueda después realizar distintas tareas lingüísticas. GPT-1 cuenta con 117 millones de parámetros. Sus capacidades siguen siendo modestas en comparación con los sistemas contemporáneos, pero sentó las bases de una nueva generación de inteligencia artificial.

## 2019 — GPT-2 y el giro económico

OpenAI presentó GPT-2, un modelo con hasta 1,5 mil millones de parámetros. Se volvió capaz de producir textos más largos y coherentes. La organización decidió inicialmente no publicar de inmediato su versión más potente, alegando los riesgos de uso indebido de la tecnología. Paralelamente, OpenAI se enfrentó a un importante problema económico, ya que entrenar modelos cada vez más potentes requiere infraestructuras informáticas extremadamente costosas. La organización creó entonces una estructura comercial bajo el control de su entidad sin fines de lucro, con un mecanismo de limitación de los beneficios destinados a los inversores. Microsoft anunció una inversión de mil millones de dólares y se convirtió en socio estratégico. Esta decisión marcó el inicio de la transformación industrial de OpenAI.

## 2020 — GPT-3 cambia las reglas del juego

En 2020, OpenAI presentó GPT-3, un modelo dotado de 175 mil millones de parámetros. Puede redactar textos, traducir documentos, responder preguntas y producir código informático a partir de instrucciones formuladas en lenguaje natural. OpenAI abrió progresivamente el acceso a sus tecnologías mediante una API, una interfaz que permite a los desarrolladores integrar sus modelos en sus propios programas. La inteligencia artificial generativa comenzaba así a convertirse en un verdadero mercado comercial.

## 2021 — Más allá del texto

OpenAI amplió su campo de acción con DALL-E, un sistema capaz de generar imágenes a partir de descripciones escritas. La organización también presentó Codex, un modelo especializado en programación informática. Estas innovaciones demuestran que la inteligencia artificial generativa abarca mucho más que la redacción. Puede intervenir en la creación artística, el desarrollo de software y muchos otros ámbitos profesionales.

## 2022 — ChatGPT, el comienzo de una revolución popular

El 30 de noviembre de 2022, OpenAI lanzó ChatGPT. A diferencia de los modelos anteriores, destinados principalmente a investigadores y desarrolladores, ChatGPT ofrece una interfaz conversacional accesible al público general. Se hizo posible dialogar con una inteligencia artificial sin poseer conocimientos técnicos específicos. Redactar una carta, comprender una lección, aprender un idioma, programar una aplicación u obtener explicaciones pasó a ser posible mediante una simple conversación. Según Sam Altman, ChatGPT alcanzó un millón de usuarios en apenas unos cinco días. Su éxito aceleró bruscamente la competición mundial en torno a la inteligencia artificial generativa.

## 2023 — El ascenso mundial y la crisis interna

En marzo de 2023, OpenAI presentó GPT-4, un modelo más potente que sus predecesores, especialmente en tareas complejas, razonamiento y análisis de contenidos. Microsoft reforzó su alianza con OpenAI mediante una inversión plurianual de varios miles de millones de dólares. Las empresas comenzaron a integrar masivamente la inteligencia artificial en sus actividades. Google, Meta, Anthropic y otros actores aceleraron sus propios desarrollos. Pero tras este éxito se gestaba una gran crisis. El 17 de noviembre de 2023, el consejo de administración anunció el despido de Sam Altman, alegando una pérdida de confianza en sus comunicaciones con los consejeros. La decisión provocó una onda expansiva. Una amplia mayoría de los empleados amenazó con abandonar la organización, mientras que Microsoft se ofreció a acoger a Altman y a varios de sus colaboradores. Unos días después, Sam Altman regresó a la dirección y el consejo de administración fue ampliamente renovado. Este episodio reveló las dificultades de gobernanza de una organización que debe conciliar una misión de interés general, inversiones considerables y un rápido crecimiento comercial.

## 2024 — La inteligencia artificial se vuelve multimodal

En mayo de 2024, OpenAI presentó GPT-4o. Esta generación marcó una evolución hacia interacciones que combinan varios tipos de contenido, como texto, imagen y audio. La organización también desarrolló Sora, un sistema de generación de vídeo a partir de instrucciones. En septiembre, OpenAI introdujo su familia de modelos o1, diseñada para dedicar más recursos al razonamiento antes de producir una respuesta. La inteligencia artificial evoluciona gradualmente desde la simple generación de contenidos hacia sistemas capaces de abordar problemas más complejos. Este periodo también estuvo marcado por la salida de varias figuras importantes, entre ellas Ilya Sutskever, cofundador y antiguo director científico.

## 2025 — Una nueva dimensión industrial

OpenAI continuó desarrollando sus modelos de razonamiento, especialmente con las familias o3 y o4-mini. El 7 de agosto de 2025, la organización lanzó GPT-5, prosiguiendo sus esfuerzos por mejorar el razonamiento, la programación y la fiabilidad de las respuestas. La inteligencia artificial se integró cada vez más en las empresas, las administraciones, la educación y la investigación científica. El 28 de octubre de 2025, OpenAI anunció también una importante reestructuración jurídica. La entidad sin fines de lucro pasó a denominarse OpenAI Foundation, mientras que la rama comercial adoptó la condición de sociedad de beneficio público bajo el nombre de OpenAI Group PBC. La fundación conservó el control de la estructura comercial. Sin embargo, esta evolución no puso fin a las preguntas sobre el equilibrio entre la misión histórica de OpenAI y sus ambiciones económicas.

## 2026 — Hacia inteligencias artificiales más autónomas

En 2026, OpenAI prosigue su transformación con la familia GPT-6. El 17 de noviembre, la organización presentó GPT-6.2 Astra y GPT-6.2 Sol, dos modelos destinados especialmente al razonamiento, la programación y las actividades profesionales. La evolución ya no se refiere únicamente a la calidad de las respuestas. Los sistemas de inteligencia artificial son progresivamente capaces de utilizar herramientas, trabajar con archivos, ejecutar tareas informáticas y participar en procesos de varios pasos. Esta transición abre el camino a los agentes inteligentes, sistemas capaces de cumplir determinadas misiones con una autonomía creciente, bajo restricciones y autorizaciones definidas. Sin embargo, estas tecnologías siguen siendo imperfectas. Pueden producir información errónea, interpretar mal las instrucciones o fallar en determinadas situaciones complejas.

## Las grandes fechas de la historia de OpenAI

- **2015:** creación de OpenAI.
- **2016:** lanzamiento de OpenAI Gym.
- **2018:** salida de Elon Musk y presentación de GPT-1.
- **2019:** GPT-2 y alianza con Microsoft.
- **2020:** lanzamiento de GPT-3.
- **2021:** presentación de DALL-E y Codex.
- **2022:** lanzamiento de ChatGPT.
- **2023:** GPT-4 y crisis de gobernanza.
- **2024:** GPT-4o, Sora y modelos de razonamiento o1.
- **2025:** GPT-5 y reestructuración jurídica.
- **2026:** familia GPT-6 y desarrollo de agentes inteligentes.

## Un éxito que plantea preguntas

La historia de OpenAI no puede reducirse a una sucesión de éxitos tecnológicos. La organización también se enfrenta a grandes interrogantes relacionados con:

- La protección de los datos personales.
- Los derechos de autor y los datos de entrenamiento.
- La transformación del mercado laboral.
- El consumo energético de las infraestructuras.
- La concentración del poder tecnológico.
- La desinformación y la fiabilidad de los contenidos generados.
- La seguridad de los sistemas autónomos.

Su ambición inicial de apertura también se contrapone con frecuencia al carácter propietario de muchos modelos avanzados. La capacidad de OpenAI para responder a estos desafíos será tan importante como sus próximos descubrimientos científicos.

## ¿Qué futuro le espera a OpenAI?

El objetivo histórico de OpenAI sigue siendo desarrollar una inteligencia artificial general que beneficie a la humanidad. Sin embargo, ninguna definición universalmente aceptada de la AGI permite hoy establecer con certeza cuándo se alcanzará ese objetivo. La competición internacional se intensifica. OpenAI debe ahora lidiar con competidores estadounidenses, europeos y asiáticos, entre ellos Google DeepMind, Anthropic, Mistral AI, Meta y DeepSeek. La próxima revolución podría residir en sistemas capaces de colaborar de manera sostenida con los seres humanos, acelerar los descubrimientos científicos y automatizar parte de las actividades intelectuales. Pero su desarrollo deberá ir acompañado de mecanismos adecuados de control, transparencia y rendición de cuentas.

## Conclusión

En once años, OpenAI pasó de ser un laboratorio de investigación a convertirse en un actor central de la transformación digital mundial. Su trayectoria ilustra la velocidad a la que una innovación científica puede convertirse en infraestructura económica y trastocar los hábitos de millones de personas. La historia de OpenAI está todavía lejos de terminar. Ahora plantea una pregunta fundamental: ¿cómo lograr que el progreso de la inteligencia artificial sirva de manera duradera al conjunto de la sociedad?

*La redacción de TAMUSNI — Tecnología, Ciencias y Futuro.* *11 de diciembre de 2026.*',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='es' AND body='## OpenAI: once años que cambiaron el mundo

El 11 de diciembre de 2015, una organización estadounidense aún desconocida para el gran público anunció su creación. Su ambición supera con creces la de una empresa tecnológica tradicional, pues busca desarrollar una inteligencia artificial capaz de beneficiar a toda la humanidad. Once años después, OpenAI se ha convertido en una de las organizaciones más influyentes del sector digital. Su historia habla tanto de una revolución científica como de una transformación económica, industrial y social.

## 2015 — El nacimiento de una ambición

OpenAI nació en San Francisco, California, por iniciativa de empresarios, ingenieros e investigadores entre los que figuran Sam Altman, Elon Musk, Greg Brockman, Ilya Sutskever, Andrej Karpathy y Wojciech Zaremba. En aquella época, la inteligencia artificial avanzaba rápidamente, pero seguía circunscrita principalmente a los laboratorios científicos y las grandes empresas tecnológicas. Los fundadores querían evitar que las tecnologías de inteligencia artificial más potentes quedaran bajo el control exclusivo de unos pocos actores privados. Por ello, OpenAI adoptó inicialmente la condición de organización sin fines de lucro. Sus patrocinadores anunciaron compromisos financieros por un total de mil millones de dólares, una suma que, sin embargo, no correspondía a financiación recibida de inmediato. El objetivo a largo plazo es desarrollar una inteligencia artificial general, también denominada AGI, capaz de realizar una gran diversidad de tareas intelectuales.

## 2016-2017 — Los primeros experimentos

Durante sus primeros años, OpenAI concentró sus esfuerzos en la investigación fundamental. Entre otras iniciativas, la organización desarrolló OpenAI Gym, un entorno que permite a los investigadores entrenar y evaluar inteligencias artificiales mediante el aprendizaje por refuerzo. Este método consiste en hacer que una máquina aprenda a través de sus experiencias, recompensando los comportamientos que le permiten alcanzar un objetivo. Los investigadores también experimentaron con la robótica, los videojuegos y la comprensión del lenguaje. En 2017, un avance externo a OpenAI influiría profundamente en sus investigaciones, cuando investigadores de Google presentaron la arquitectura Transformer. Esta se convertiría en uno de los fundamentos técnicos de los futuros modelos GPT.

## 2018 — La salida de Elon Musk y el nacimiento de GPT

En febrero de 2018, Elon Musk abandonó el consejo de administración de OpenAI. Las divergencias sobre la financiación, la gobernanza y la orientación de la organización contribuirían posteriormente a enfrentar a los antiguos socios. Ese mismo año, OpenAI presentó GPT-1. GPT significa Generative Pre-trained Transformer, es decir, «transformador generativo preentrenado». El principio consiste en entrenar un modelo informático con grandes cantidades de textos para que aprenda las estructuras del lenguaje y pueda después realizar distintas tareas lingüísticas. GPT-1 cuenta con 117 millones de parámetros. Sus capacidades siguen siendo modestas en comparación con los sistemas contemporáneos, pero sentó las bases de una nueva generación de inteligencia artificial.

## 2019 — GPT-2 y el giro económico

OpenAI presentó GPT-2, un modelo con hasta 1,5 mil millones de parámetros. Se volvió capaz de producir textos más largos y coherentes. La organización decidió inicialmente no publicar de inmediato su versión más potente, alegando los riesgos de uso indebido de la tecnología. Paralelamente, OpenAI se enfrentó a un importante problema económico, ya que entrenar modelos cada vez más potentes requiere infraestructuras informáticas extremadamente costosas. La organización creó entonces una estructura comercial bajo el control de su entidad sin fines de lucro, con un mecanismo de limitación de los beneficios destinados a los inversores. Microsoft anunció una inversión de mil millones de dólares y se convirtió en socio estratégico. Esta decisión marcó el inicio de la transformación industrial de OpenAI.

## 2020 — GPT-3 cambia las reglas del juego

En 2020, OpenAI presentó GPT-3, un modelo dotado de 175 mil millones de parámetros. Puede redactar textos, traducir documentos, responder preguntas y producir código informático a partir de instrucciones formuladas en lenguaje natural. OpenAI abrió progresivamente el acceso a sus tecnologías mediante una API, una interfaz que permite a los desarrolladores integrar sus modelos en sus propios programas. La inteligencia artificial generativa comenzaba así a convertirse en un verdadero mercado comercial.

## 2021 — Más allá del texto

OpenAI amplió su campo de acción con DALL-E, un sistema capaz de generar imágenes a partir de descripciones escritas. La organización también presentó Codex, un modelo especializado en programación informática. Estas innovaciones demuestran que la inteligencia artificial generativa abarca mucho más que la redacción. Puede intervenir en la creación artística, el desarrollo de software y muchos otros ámbitos profesionales.

## 2022 — ChatGPT, el comienzo de una revolución popular

El 30 de noviembre de 2022, OpenAI lanzó ChatGPT. A diferencia de los modelos anteriores, destinados principalmente a investigadores y desarrolladores, ChatGPT ofrece una interfaz conversacional accesible al público general. Se hizo posible dialogar con una inteligencia artificial sin poseer conocimientos técnicos específicos. Redactar una carta, comprender una lección, aprender un idioma, programar una aplicación u obtener explicaciones pasó a ser posible mediante una simple conversación. Según Sam Altman, ChatGPT alcanzó un millón de usuarios en apenas unos cinco días. Su éxito aceleró bruscamente la competición mundial en torno a la inteligencia artificial generativa.

## 2023 — El ascenso mundial y la crisis interna

En marzo de 2023, OpenAI presentó GPT-4, un modelo más potente que sus predecesores, especialmente en tareas complejas, razonamiento y análisis de contenidos. Microsoft reforzó su alianza con OpenAI mediante una inversión plurianual de varios miles de millones de dólares. Las empresas comenzaron a integrar masivamente la inteligencia artificial en sus actividades. Google, Meta, Anthropic y otros actores aceleraron sus propios desarrollos. Pero tras este éxito se gestaba una gran crisis. El 17 de noviembre de 2023, el consejo de administración anunció el despido de Sam Altman, alegando una pérdida de confianza en sus comunicaciones con los consejeros. La decisión provocó una onda expansiva. Una amplia mayoría de los empleados amenazó con abandonar la organización, mientras que Microsoft se ofreció a acoger a Altman y a varios de sus colaboradores. Unos días después, Sam Altman regresó a la dirección y el consejo de administración fue ampliamente renovado. Este episodio reveló las dificultades de gobernanza de una organización que debe conciliar una misión de interés general, inversiones considerables y un rápido crecimiento comercial.

## 2024 — La inteligencia artificial se vuelve multimodal

En mayo de 2024, OpenAI presentó GPT-4o. Esta generación marcó una evolución hacia interacciones que combinan varios tipos de contenido, como texto, imagen y audio. La organización también desarrolló Sora, un sistema de generación de vídeo a partir de instrucciones. En septiembre, OpenAI introdujo su familia de modelos o1, diseñada para dedicar más recursos al razonamiento antes de producir una respuesta. La inteligencia artificial evoluciona gradualmente desde la simple generación de contenidos hacia sistemas capaces de abordar problemas más complejos. Este periodo también estuvo marcado por la salida de varias figuras importantes, entre ellas Ilya Sutskever, cofundador y antiguo director científico.

## 2025 — Una nueva dimensión industrial

OpenAI continuó desarrollando sus modelos de razonamiento, especialmente con las familias o3 y o4-mini. El 7 de agosto de 2025, la organización lanzó GPT-5, prosiguiendo sus esfuerzos por mejorar el razonamiento, la programación y la fiabilidad de las respuestas. La inteligencia artificial se integró cada vez más en las empresas, las administraciones, la educación y la investigación científica. El 28 de octubre de 2025, OpenAI anunció también una importante reestructuración jurídica. La entidad sin fines de lucro pasó a denominarse OpenAI Foundation, mientras que la rama comercial adoptó la condición de sociedad de beneficio público bajo el nombre de OpenAI Group PBC. La fundación conservó el control de la estructura comercial. Sin embargo, esta evolución no puso fin a las preguntas sobre el equilibrio entre la misión histórica de OpenAI y sus ambiciones económicas.

## 2026 — Hacia inteligencias artificiales más autónomas

En 2026, OpenAI prosigue su transformación con la familia GPT-6. El 17 de noviembre, la organización presentó GPT-6.2 Astra y GPT-6.2 Sol, dos modelos destinados especialmente al razonamiento, la programación y las actividades profesionales. La evolución ya no se refiere únicamente a la calidad de las respuestas. Los sistemas de inteligencia artificial son progresivamente capaces de utilizar herramientas, trabajar con archivos, ejecutar tareas informáticas y participar en procesos de varios pasos. Esta transición abre el camino a los agentes inteligentes, sistemas capaces de cumplir determinadas misiones con una autonomía creciente, bajo restricciones y autorizaciones definidas. Sin embargo, estas tecnologías siguen siendo imperfectas. Pueden producir información errónea, interpretar mal las instrucciones o fallar en determinadas situaciones complejas.

## Las grandes fechas de la historia de OpenAI

- **2015:** creación de OpenAI.
- **2016:** lanzamiento de OpenAI Gym.
- **2018:** salida de Elon Musk y presentación de GPT-1.
- **2019:** GPT-2 y alianza con Microsoft.
- **2020:** lanzamiento de GPT-3.
- **2021:** presentación de DALL-E y Codex.
- **2022:** lanzamiento de ChatGPT.
- **2023:** GPT-4 y crisis de gobernanza.
- **2024:** GPT-4o, Sora y modelos de razonamiento o1.
- **2025:** GPT-5 y reestructuración jurídica.
- **2026:** familia GPT-6 y desarrollo de agentes inteligentes.

## Un éxito que plantea preguntas

La historia de OpenAI no puede reducirse a una sucesión de éxitos tecnológicos. La organización también se enfrenta a grandes interrogantes relacionados con

- La protección de los datos personales.
- Los derechos de autor y los datos de entrenamiento.
- La transformación del mercado laboral.
- El consumo energético de las infraestructuras.
- La concentración del poder tecnológico.
- La desinformación y la fiabilidad de los contenidos generados.
- La seguridad de los sistemas autónomos.

Su ambición inicial de apertura también se contrapone con frecuencia al carácter propietario de muchos modelos avanzados. La capacidad de OpenAI para responder a estos desafíos será tan importante como sus próximos descubrimientos científicos.

## ¿Qué futuro le espera a OpenAI?

El objetivo histórico de OpenAI sigue siendo desarrollar una inteligencia artificial general que beneficie a la humanidad. Sin embargo, ninguna definición universalmente aceptada de la AGI permite hoy establecer con certeza cuándo se alcanzará ese objetivo. La competición internacional se intensifica. OpenAI debe ahora lidiar con competidores estadounidenses, europeos y asiáticos, entre ellos Google DeepMind, Anthropic, Mistral AI, Meta y DeepSeek. La próxima revolución podría residir en sistemas capaces de colaborar de manera sostenida con los seres humanos, acelerar los descubrimientos científicos y automatizar parte de las actividades intelectuales. Pero su desarrollo deberá ir acompañado de mecanismos adecuados de control, transparencia y rendición de cuentas.

## Conclusión

En once años, OpenAI pasó de ser un laboratorio de investigación a convertirse en un actor central de la transformación digital mundial. Su trayectoria ilustra la velocidad a la que una innovación científica puede convertirse en infraestructura económica y trastocar los hábitos de millones de personas. La historia de OpenAI está todavía lejos de terminar. Ahora plantea una pregunta fundamental, ¿cómo lograr que el progreso de la inteligencia artificial sirva de manera duradera al conjunto de la sociedad?

*La redacción de TAMUSNI — Tecnología, Ciencias y Futuro.* *11 de diciembre de 2026.*';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-18d14111-bf66-4832-9d40-5d3f02d5b294-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='pt';
UPDATE content_translations_extra SET body='## OpenAI: onze anos que mudaram o mundo

Em 11 de dezembro de 2015, uma organização americana ainda desconhecida do grande público anunciou sua criação. Sua ambição vai muito além da de uma empresa tradicional de tecnologia, pois busca desenvolver uma inteligência artificial capaz de beneficiar toda a humanidade. Onze anos depois, a OpenAI tornou-se uma das organizações mais influentes do setor digital. Sua história conta tanto uma revolução científica quanto uma transformação econômica, industrial e social.

## 2015 — O nascimento de uma ambição

A OpenAI nasceu em São Francisco, na Califórnia, por iniciativa de empresários, engenheiros e pesquisadores, entre os quais Sam Altman, Elon Musk, Greg Brockman, Ilya Sutskever, Andrej Karpathy e Wojciech Zaremba. Na época, a inteligência artificial avançava rapidamente, mas permanecia restrita sobretudo aos laboratórios científicos e às grandes empresas de tecnologia. Os fundadores queriam evitar que as tecnologias de inteligência artificial mais poderosas fossem controladas exclusivamente por alguns poucos agentes privados. Por isso, a OpenAI adotou inicialmente o estatuto de organização sem fins lucrativos. Seus apoiadores anunciaram compromissos financeiros que totalizavam um bilhão de dólares, uma quantia que, contudo, não correspondia a financiamento recebido de imediato. O objetivo de longo prazo é desenvolver uma inteligência artificial geral, também chamada de AGI, capaz de realizar uma grande diversidade de tarefas intelectuais.

## 2016-2017 — As primeiras experimentações

Durante seus primeiros anos, a OpenAI concentrou seus esforços na pesquisa fundamental. A organização desenvolveu, entre outras iniciativas, o OpenAI Gym, um ambiente que permite aos pesquisadores treinar e avaliar inteligências artificiais por meio de aprendizado por reforço. Esse método consiste em fazer uma máquina aprender com suas experiências, recompensando os comportamentos que lhe permitem atingir um objetivo. Os pesquisadores também fizeram experimentos com robótica, videogames e compreensão da linguagem. Em 2017, um avanço externo à OpenAI influenciaria profundamente suas pesquisas, quando pesquisadores do Google apresentaram a arquitetura Transformer. Ela se tornaria um dos fundamentos técnicos dos futuros modelos GPT.

## 2018 — A saída de Elon Musk e o nascimento do GPT

Em fevereiro de 2018, Elon Musk deixou o conselho de administração da OpenAI. As divergências sobre o financiamento, a governança e o rumo da organização contribuiriam posteriormente para colocar os antigos parceiros em conflito. No mesmo ano, a OpenAI apresentou o GPT-1. GPT significa Generative Pre-trained Transformer, ou «transformador generativo pré-treinado». O princípio consiste em treinar um modelo computacional com grandes quantidades de textos para que ele aprenda as estruturas da linguagem e possa, em seguida, realizar diferentes tarefas linguísticas. O GPT-1 possui 117 milhões de parâmetros. Suas capacidades permanecem modestas em comparação com os sistemas contemporâneos, mas ele lançou as bases de uma nova geração de inteligência artificial.

## 2019 — GPT-2 e a virada econômica

A OpenAI apresentou o GPT-2, um modelo com até 1,5 bilhão de parâmetros. Ele se tornou capaz de produzir textos mais longos e coerentes. Inicialmente, a organização optou por não divulgar de imediato sua versão mais poderosa, invocando os riscos de uso indevido da tecnologia. Paralelamente, a OpenAI enfrentou um grande problema econômico, pois treinar modelos cada vez mais capazes exige infraestrutura computacional extremamente cara. A organização criou então uma estrutura comercial sob o controle de sua entidade sem fins lucrativos, com um mecanismo de limitação dos lucros destinados aos investidores. A Microsoft anunciou um investimento de um bilhão de dólares e tornou-se parceira estratégica. Essa decisão marcou o início da transformação industrial da OpenAI.

## 2020 — GPT-3 muda as regras do jogo

Em 2020, a OpenAI apresentou o GPT-3, um modelo com 175 bilhões de parâmetros. Ele pode redigir textos, traduzir documentos, responder a perguntas e produzir código de computador a partir de instruções formuladas em linguagem natural. A OpenAI abriu gradualmente o acesso às suas tecnologias por meio de uma API, uma interface que permite aos desenvolvedores integrar seus modelos aos próprios programas. A inteligência artificial generativa começava então a se tornar um verdadeiro mercado comercial.

## 2021 — Além do texto

A OpenAI ampliou seu campo de atuação com o DALL-E, um sistema capaz de gerar imagens a partir de descrições escritas. A organização também apresentou o Codex, um modelo especializado em programação de computadores. Essas inovações demonstram que a inteligência artificial generativa vai além da redação. Ela pode atuar na criação artística, no desenvolvimento de software e em muitos outros campos profissionais.

## 2022 — ChatGPT, o início de uma revolução popular

Em 30 de novembro de 2022, a OpenAI lançou o ChatGPT. Diferentemente dos modelos anteriores, destinados principalmente a pesquisadores e desenvolvedores, o ChatGPT oferece uma interface de conversação acessível ao grande público. Tornou-se possível dialogar com uma inteligência artificial sem possuir conhecimentos técnicos específicos. Redigir uma carta, compreender uma aula, aprender um idioma, programar um aplicativo ou obter explicações passou a ser possível por meio de uma simples conversa. Segundo Sam Altman, o ChatGPT atingiu um milhão de usuários em apenas cerca de cinco dias. Seu sucesso acelerou bruscamente a competição mundial em torno da inteligência artificial generativa.

## 2023 — A ascensão mundial e a crise interna

Em março de 2023, a OpenAI apresentou o GPT-4, um modelo mais capaz que seus antecessores, especialmente em tarefas complexas, raciocínio e análise de conteúdo. A Microsoft fortaleceu sua parceria com a OpenAI por meio de um investimento plurianual de vários bilhões de dólares. As empresas começaram a integrar a inteligência artificial em larga escala às suas atividades. Google, Meta, Anthropic e outros participantes aceleraram seus próprios desenvolvimentos. Mas, por trás desse sucesso, preparava-se uma grande crise. Em 17 de novembro de 2023, o conselho de administração anunciou a demissão de Sam Altman, alegando perda de confiança nas comunicações dele com os conselheiros. A decisão provocou uma onda de choque. Uma ampla maioria dos funcionários ameaçou deixar a organização, enquanto a Microsoft se ofereceu para receber Altman e vários de seus colaboradores. Alguns dias depois, Sam Altman voltou à direção e o conselho de administração foi amplamente reformulado. O episódio revelou as dificuldades de governança de uma organização que precisa conciliar uma missão de interesse público, investimentos consideráveis e rápido crescimento comercial.

## 2024 — A inteligência artificial torna-se multimodal

Em maio de 2024, a OpenAI apresentou o GPT-4o. Essa geração marcou uma evolução rumo a interações que combinam vários tipos de conteúdo, incluindo texto, imagem e áudio. A organização também desenvolveu o Sora, um sistema de geração de vídeo a partir de instruções. Em setembro, a OpenAI introduziu sua família de modelos o1, concebida para dedicar mais recursos ao raciocínio antes de produzir uma resposta. A inteligência artificial evolui gradualmente de um simples gerador de conteúdo para sistemas capazes de lidar com problemas mais complexos. Esse período também foi marcado pela saída de várias personalidades importantes, entre elas Ilya Sutskever, cofundador e ex-diretor científico.

## 2025 — Uma nova dimensão industrial

A OpenAI prosseguiu com o desenvolvimento de seus modelos de raciocínio, especialmente com as famílias o3 e o4-mini. Em 7 de agosto de 2025, a organização lançou o GPT-5, dando continuidade aos esforços para melhorar o raciocínio, a programação e a confiabilidade das respostas. A inteligência artificial passou a se integrar cada vez mais às empresas, às administrações públicas, à educação e à pesquisa científica. Em 28 de outubro de 2025, a OpenAI também anunciou uma importante reestruturação jurídica. A entidade sem fins lucrativos passou a se chamar OpenAI Foundation, enquanto a divisão comercial adotou o estatuto de sociedade de benefício público sob o nome OpenAI Group PBC. A fundação manteve o controle da estrutura comercial. Essa evolução, contudo, não encerrou os questionamentos sobre o equilíbrio entre a missão histórica da OpenAI e suas ambições econômicas.

## 2026 — Rumo a inteligências artificiais mais autônomas

Em 2026, a OpenAI prossegue com sua transformação por meio da família GPT-6. Em 17 de novembro, a organização apresentou o GPT-6.2 Astra e o GPT-6.2 Sol, dois modelos destinados especialmente ao raciocínio, à programação e às atividades profissionais. A evolução já não diz respeito apenas à qualidade das respostas. Os sistemas de inteligência artificial estão progressivamente se tornando capazes de usar ferramentas, trabalhar com arquivos, executar tarefas computacionais e participar de processos com várias etapas. Essa transição abre caminho para os agentes inteligentes, sistemas capazes de cumprir determinadas missões com autonomia crescente, sob restrições e autorizações definidas. Contudo, essas tecnologias continuam imperfeitas. Elas podem produzir informações incorretas, interpretar mal instruções ou falhar em certas situações complexas.

## As grandes datas da história da OpenAI

- **2015:** criação da OpenAI.
- **2016:** lançamento do OpenAI Gym.
- **2018:** saída de Elon Musk e apresentação do GPT-1.
- **2019:** GPT-2 e parceria com a Microsoft.
- **2020:** lançamento do GPT-3.
- **2021:** apresentação do DALL-E e do Codex.
- **2022:** lançamento do ChatGPT.
- **2023:** GPT-4 e crise de governança.
- **2024:** GPT-4o, Sora e modelos de raciocínio o1.
- **2025:** GPT-5 e reestruturação jurídica.
- **2026:** família GPT-6 e desenvolvimento de agentes inteligentes.

## Um sucesso que levanta questões

A história da OpenAI não pode ser reduzida a uma sucessão de sucessos tecnológicos. A organização também enfrenta grandes questionamentos relativos a:

- Proteção de dados pessoais.
- Direitos autorais e dados de treinamento.
- Transformação do mercado de trabalho.
- Consumo de energia da infraestrutura.
- Concentração do poder tecnológico.
- Desinformação e confiabilidade dos conteúdos gerados.
- Segurança dos sistemas autônomos.

Sua ambição inicial de abertura também é frequentemente confrontada com o caráter proprietário de muitos modelos avançados. A capacidade da OpenAI de responder a esses desafios será tão importante quanto suas próximas descobertas científicas.

## Qual é o futuro da OpenAI?

O objetivo histórico da OpenAI continua sendo desenvolver uma inteligência artificial geral que beneficie a humanidade. No entanto, nenhuma definição universalmente aceita de AGI permite hoje estabelecer com certeza quando esse objetivo será alcançado. A competição internacional se intensifica. A OpenAI precisa agora lidar com concorrentes americanos, europeus e asiáticos, entre os quais Google DeepMind, Anthropic, Mistral AI, Meta e DeepSeek. A próxima revolução poderá estar em sistemas capazes de colaborar de forma contínua com os humanos, acelerar descobertas científicas e automatizar parte das atividades intelectuais. Mas seu desenvolvimento deverá ser acompanhado de mecanismos adequados de controle, transparência e responsabilização.

## Conclusão

Em onze anos, a OpenAI passou de laboratório de pesquisa a um ator central da transformação digital mundial. Sua trajetória ilustra a velocidade com que uma inovação científica pode se tornar infraestrutura econômica e transformar radicalmente os hábitos de milhões de pessoas. A história da OpenAI ainda está longe de terminar. Ela coloca agora uma questão fundamental: como garantir que o avanço da inteligência artificial sirva de forma duradoura à sociedade como um todo?

*A redação da TAMUSNI — Tecnologia, Ciências & Futuro.* *11 de dezembro de 2026.*',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='18d14111-bf66-4832-9d40-5d3f02d5b294' AND locale='pt' AND body='## OpenAI: onze anos que mudaram o mundo

Em 11 de dezembro de 2015, uma organização americana ainda desconhecida do grande público anunciou sua criação. Sua ambição vai muito além da de uma empresa tradicional de tecnologia, pois busca desenvolver uma inteligência artificial capaz de beneficiar toda a humanidade. Onze anos depois, a OpenAI tornou-se uma das organizações mais influentes do setor digital. Sua história conta tanto uma revolução científica quanto uma transformação econômica, industrial e social.

## 2015 — O nascimento de uma ambição

A OpenAI nasceu em São Francisco, na Califórnia, por iniciativa de empresários, engenheiros e pesquisadores, entre os quais Sam Altman, Elon Musk, Greg Brockman, Ilya Sutskever, Andrej Karpathy e Wojciech Zaremba. Na época, a inteligência artificial avançava rapidamente, mas permanecia restrita sobretudo aos laboratórios científicos e às grandes empresas de tecnologia. Os fundadores queriam evitar que as tecnologias de inteligência artificial mais poderosas fossem controladas exclusivamente por alguns poucos agentes privados. Por isso, a OpenAI adotou inicialmente o estatuto de organização sem fins lucrativos. Seus apoiadores anunciaram compromissos financeiros que totalizavam um bilhão de dólares, uma quantia que, contudo, não correspondia a financiamento recebido de imediato. O objetivo de longo prazo é desenvolver uma inteligência artificial geral, também chamada de AGI, capaz de realizar uma grande diversidade de tarefas intelectuais.

## 2016-2017 — As primeiras experimentações

Durante seus primeiros anos, a OpenAI concentrou seus esforços na pesquisa fundamental. A organização desenvolveu, entre outras iniciativas, o OpenAI Gym, um ambiente que permite aos pesquisadores treinar e avaliar inteligências artificiais por meio de aprendizado por reforço. Esse método consiste em fazer uma máquina aprender com suas experiências, recompensando os comportamentos que lhe permitem atingir um objetivo. Os pesquisadores também fizeram experimentos com robótica, videogames e compreensão da linguagem. Em 2017, um avanço externo à OpenAI influenciaria profundamente suas pesquisas, quando pesquisadores do Google apresentaram a arquitetura Transformer. Ela se tornaria um dos fundamentos técnicos dos futuros modelos GPT.

## 2018 — A saída de Elon Musk e o nascimento do GPT

Em fevereiro de 2018, Elon Musk deixou o conselho de administração da OpenAI. As divergências sobre o financiamento, a governança e o rumo da organização contribuiriam posteriormente para colocar os antigos parceiros em conflito. No mesmo ano, a OpenAI apresentou o GPT-1. GPT significa Generative Pre-trained Transformer, ou «transformador generativo pré-treinado». O princípio consiste em treinar um modelo computacional com grandes quantidades de textos para que ele aprenda as estruturas da linguagem e possa, em seguida, realizar diferentes tarefas linguísticas. O GPT-1 possui 117 milhões de parâmetros. Suas capacidades permanecem modestas em comparação com os sistemas contemporâneos, mas ele lançou as bases de uma nova geração de inteligência artificial.

## 2019 — GPT-2 e a virada econômica

A OpenAI apresentou o GPT-2, um modelo com até 1,5 bilhão de parâmetros. Ele se tornou capaz de produzir textos mais longos e coerentes. Inicialmente, a organização optou por não divulgar de imediato sua versão mais poderosa, invocando os riscos de uso indevido da tecnologia. Paralelamente, a OpenAI enfrentou um grande problema econômico, pois treinar modelos cada vez mais capazes exige infraestrutura computacional extremamente cara. A organização criou então uma estrutura comercial sob o controle de sua entidade sem fins lucrativos, com um mecanismo de limitação dos lucros destinados aos investidores. A Microsoft anunciou um investimento de um bilhão de dólares e tornou-se parceira estratégica. Essa decisão marcou o início da transformação industrial da OpenAI.

## 2020 — GPT-3 muda as regras do jogo

Em 2020, a OpenAI apresentou o GPT-3, um modelo com 175 bilhões de parâmetros. Ele pode redigir textos, traduzir documentos, responder a perguntas e produzir código de computador a partir de instruções formuladas em linguagem natural. A OpenAI abriu gradualmente o acesso às suas tecnologias por meio de uma API, uma interface que permite aos desenvolvedores integrar seus modelos aos próprios programas. A inteligência artificial generativa começava então a se tornar um verdadeiro mercado comercial.

## 2021 — Além do texto

A OpenAI ampliou seu campo de atuação com o DALL-E, um sistema capaz de gerar imagens a partir de descrições escritas. A organização também apresentou o Codex, um modelo especializado em programação de computadores. Essas inovações demonstram que a inteligência artificial generativa vai além da redação. Ela pode atuar na criação artística, no desenvolvimento de software e em muitos outros campos profissionais.

## 2022 — ChatGPT, o início de uma revolução popular

Em 30 de novembro de 2022, a OpenAI lançou o ChatGPT. Diferentemente dos modelos anteriores, destinados principalmente a pesquisadores e desenvolvedores, o ChatGPT oferece uma interface de conversação acessível ao grande público. Tornou-se possível dialogar com uma inteligência artificial sem possuir conhecimentos técnicos específicos. Redigir uma carta, compreender uma aula, aprender um idioma, programar um aplicativo ou obter explicações passou a ser possível por meio de uma simples conversa. Segundo Sam Altman, o ChatGPT atingiu um milhão de usuários em apenas cerca de cinco dias. Seu sucesso acelerou bruscamente a competição mundial em torno da inteligência artificial generativa.

## 2023 — A ascensão mundial e a crise interna

Em março de 2023, a OpenAI apresentou o GPT-4, um modelo mais capaz que seus antecessores, especialmente em tarefas complexas, raciocínio e análise de conteúdo. A Microsoft fortaleceu sua parceria com a OpenAI por meio de um investimento plurianual de vários bilhões de dólares. As empresas começaram a integrar a inteligência artificial em larga escala às suas atividades. Google, Meta, Anthropic e outros participantes aceleraram seus próprios desenvolvimentos. Mas, por trás desse sucesso, preparava-se uma grande crise. Em 17 de novembro de 2023, o conselho de administração anunciou a demissão de Sam Altman, alegando perda de confiança nas comunicações dele com os conselheiros. A decisão provocou uma onda de choque. Uma ampla maioria dos funcionários ameaçou deixar a organização, enquanto a Microsoft se ofereceu para receber Altman e vários de seus colaboradores. Alguns dias depois, Sam Altman voltou à direção e o conselho de administração foi amplamente reformulado. O episódio revelou as dificuldades de governança de uma organização que precisa conciliar uma missão de interesse público, investimentos consideráveis e rápido crescimento comercial.

## 2024 — A inteligência artificial torna-se multimodal

Em maio de 2024, a OpenAI apresentou o GPT-4o. Essa geração marcou uma evolução rumo a interações que combinam vários tipos de conteúdo, incluindo texto, imagem e áudio. A organização também desenvolveu o Sora, um sistema de geração de vídeo a partir de instruções. Em setembro, a OpenAI introduziu sua família de modelos o1, concebida para dedicar mais recursos ao raciocínio antes de produzir uma resposta. A inteligência artificial evolui gradualmente de um simples gerador de conteúdo para sistemas capazes de lidar com problemas mais complexos. Esse período também foi marcado pela saída de várias personalidades importantes, entre elas Ilya Sutskever, cofundador e ex-diretor científico.

## 2025 — Uma nova dimensão industrial

A OpenAI prosseguiu com o desenvolvimento de seus modelos de raciocínio, especialmente com as famílias o3 e o4-mini. Em 7 de agosto de 2025, a organização lançou o GPT-5, dando continuidade aos esforços para melhorar o raciocínio, a programação e a confiabilidade das respostas. A inteligência artificial passou a se integrar cada vez mais às empresas, às administrações públicas, à educação e à pesquisa científica. Em 28 de outubro de 2025, a OpenAI também anunciou uma importante reestruturação jurídica. A entidade sem fins lucrativos passou a se chamar OpenAI Foundation, enquanto a divisão comercial adotou o estatuto de sociedade de benefício público sob o nome OpenAI Group PBC. A fundação manteve o controle da estrutura comercial. Essa evolução, contudo, não encerrou os questionamentos sobre o equilíbrio entre a missão histórica da OpenAI e suas ambições econômicas.

## 2026 — Rumo a inteligências artificiais mais autônomas

Em 2026, a OpenAI prossegue com sua transformação por meio da família GPT-6. Em 17 de novembro, a organização apresentou o GPT-6.2 Astra e o GPT-6.2 Sol, dois modelos destinados especialmente ao raciocínio, à programação e às atividades profissionais. A evolução já não diz respeito apenas à qualidade das respostas. Os sistemas de inteligência artificial estão progressivamente se tornando capazes de usar ferramentas, trabalhar com arquivos, executar tarefas computacionais e participar de processos com várias etapas. Essa transição abre caminho para os agentes inteligentes, sistemas capazes de cumprir determinadas missões com autonomia crescente, sob restrições e autorizações definidas. Contudo, essas tecnologias continuam imperfeitas. Elas podem produzir informações incorretas, interpretar mal instruções ou falhar em certas situações complexas.

## As grandes datas da história da OpenAI

- **2015:** criação da OpenAI.
- **2016:** lançamento do OpenAI Gym.
- **2018:** saída de Elon Musk e apresentação do GPT-1.
- **2019:** GPT-2 e parceria com a Microsoft.
- **2020:** lançamento do GPT-3.
- **2021:** apresentação do DALL-E e do Codex.
- **2022:** lançamento do ChatGPT.
- **2023:** GPT-4 e crise de governança.
- **2024:** GPT-4o, Sora e modelos de raciocínio o1.
- **2025:** GPT-5 e reestruturação jurídica.
- **2026:** família GPT-6 e desenvolvimento de agentes inteligentes.

## Um sucesso que levanta questões

A história da OpenAI não pode ser reduzida a uma sucessão de sucessos tecnológicos. A organização também enfrenta grandes questionamentos relativos a

- Proteção de dados pessoais.
- Direitos autorais e dados de treinamento.
- Transformação do mercado de trabalho.
- Consumo de energia da infraestrutura.
- Concentração do poder tecnológico.
- Desinformação e confiabilidade dos conteúdos gerados.
- Segurança dos sistemas autônomos.

Sua ambição inicial de abertura também é frequentemente confrontada com o caráter proprietário de muitos modelos avançados. A capacidade da OpenAI de responder a esses desafios será tão importante quanto suas próximas descobertas científicas.

## Qual é o futuro da OpenAI?

O objetivo histórico da OpenAI continua sendo desenvolver uma inteligência artificial geral que beneficie a humanidade. No entanto, nenhuma definição universalmente aceita de AGI permite hoje estabelecer com certeza quando esse objetivo será alcançado. A competição internacional se intensifica. A OpenAI precisa agora lidar com concorrentes americanos, europeus e asiáticos, entre os quais Google DeepMind, Anthropic, Mistral AI, Meta e DeepSeek. A próxima revolução poderá estar em sistemas capazes de colaborar de forma contínua com os humanos, acelerar descobertas científicas e automatizar parte das atividades intelectuais. Mas seu desenvolvimento deverá ser acompanhado de mecanismos adequados de controle, transparência e responsabilização.

## Conclusão

Em onze anos, a OpenAI passou de laboratório de pesquisa a um ator central da transformação digital mundial. Sua trajetória ilustra a velocidade com que uma inovação científica pode se tornar infraestrutura econômica e transformar radicalmente os hábitos de milhões de pessoas. A história da OpenAI ainda está longe de terminar. Ela coloca agora uma questão fundamental, como garantir que o avanço da inteligência artificial sirva de forma duradoura à sociedade como um todo?

*A redação da TAMUSNI — Tecnologia, Ciências & Futuro.* *11 de dezembro de 2026.*';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-editorial-imap-heliosphere-2026-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='editorial-imap-heliosphere-2026' AND locale='ar';
UPDATE content_translations SET body='## رسم خريطة لحدود غير مرئية

الغلاف الشمسي هو المنطقة التي تهيمن عليها الرياح الشمسية والمجال المغناطيسي للشمس. ويشكل فقاعة واسعة حول النظام الشمسي ويتفاعل مع الوسط بين النجمي. ولا يمكن تصوير شكله مباشرة كما يُصوَّر كوكب، بل يستدل العلماء عليه من قياسات للجسيمات النشطة والمجالات تُجرى عن بُعد.

## النتائج الأولى لمهمة IMAP

تشير ناسا إلى أن الأشهر الستة الأولى من رصد IMAP كشفت عن بنى جديدة عند حدود هذه المنطقة. ومن بينها بنية خيطية توحي بأن حافة الغلاف الشمسي ليست غلافًا أملس ساكنًا. وتقدم البيانات أيضًا تفاصيل إضافية عن ذيل الغلاف الشمسي والمجالات المغناطيسية المجاورة بين النجمية.

## لماذا تهم هذه الخرائط؟

يسهم الغلاف الشمسي في تعديل تدفق جزء من الجسيمات النشطة القادمة من الفضاء بين النجمي. ويساعد فهم شكله وتغيراته على وصف البيئة التي تتحرك فيها المسابير البعيدة وصفًا أدق، وكذلك الجوار المجري المباشر للشمس. وينتمي هذا الموضوع إلى فيزياء البلازما بقدر انتمائه إلى علم الفلك.

## مهمة مصممة لتراكم البيانات

انطلقت IMAP في عام 2025، وترصد من نقطة لاغرانج L1 الواقعة بين الأرض والشمس. وتمثل الخرائط الأولى بداية المهمة، ولا تقدم وصفًا نهائيًا. ولا بد من متابعة البنى المكتشفة عبر الزمن ومقارنتها بنماذج فيزيائية للتمييز بين التأثيرات المستمرة والتغيرات المؤقتة.

## علم يتطلب الصبر

تكمن قيمة IMAP بدرجة أقل في صورة مذهلة وبدرجة أكبر في استمرارية قياساتها. ويمكن لكل فترة رصد جديدة أن تزيد دقة فهم هندسة الغلاف الشمسي وظروف الوسط بين النجمي المحلي.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='editorial-imap-heliosphere-2026' AND locale='ar' AND body='## رسم خريطة لحدود غير مرئية

الغلاف الشمسي هو المنطقة التي تهيمن عليها الرياح الشمسية والمجال المغناطيسي للشمس. ويشكل فقاعة واسعة حول النظام الشمسي ويتفاعل مع الوسط بين النجمي. ولا يمكن تصوير شكله مباشرة كما يُصوَّر كوكب، بل يستدل العلماء عليه من قياسات للجسيمات النشطة والمجالات تُجرى عن بُعد.

## النتائج الأولى لمهمة IMAP

تشير ناسا إلى أن الأشهر الستة الأولى من رصد IMAP كشفت عن بنى جديدة عند حدود هذه المنطقة. ومن بينها خيط يوحي بأن حافة الغلاف الشمسي ليست غلافًا أملس ساكنًا. وتقدم البيانات أيضًا تفاصيل إضافية عن ذيل الغلاف الشمسي والمجالات المغناطيسية المجاورة بين النجمية.

## لماذا تهم هذه الخرائط؟

يسهم الغلاف الشمسي في تعديل تدفق جزء من الجسيمات النشطة القادمة من الفضاء بين النجمي. ويساعد فهم شكله وتغيراته على وصف البيئة التي تتحرك فيها المسابير البعيدة وصفًا أدق، وكذلك الجوار المجري المباشر للشمس. وينتمي هذا الموضوع إلى فيزياء البلازما بقدر انتمائه إلى علم الفلك.

## مهمة مصممة لتراكم البيانات

انطلقت IMAP في عام 2025، وترصد من نقطة لاغرانج L1 الواقعة بين الأرض والشمس. وتمثل الخرائط الأولى بداية المهمة، ولا تقدم وصفًا نهائيًا. ولا بد من متابعة البنى المكتشفة عبر الزمن ومقارنتها بنماذج فيزيائية للتمييز بين التأثيرات المستمرة والتغيرات المؤقتة.

## علم يتطلب الصبر

تكمن قيمة IMAP بدرجة أقل في صورة مذهلة وبدرجة أكبر في استمرارية قياساتها. ويمكن لكل فترة رصد جديدة أن تزيد دقة فهم هندسة الغلاف الشمسي وظروف الوسط بين النجمي المحلي.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-a5c6b2c2-ee86-47ca-983f-63f139e51441-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='a5c6b2c2-ee86-47ca-983f-63f139e51441' AND locale='ar';
UPDATE content_translations SET body='تم إعادة هندسة تطبيق Gemini ليعمل على الأجهزة ذات الذاكرة المحدودة، مما يتيح ميزات مثل Gemini Live وإنشاء صور مخصصة. يمكن للمستخدمين تنزيل التطبيق من Google Play أو استخدامه على الأجهزة التي ثبّته عليها مسبقًا شركاء مثل Transsion. تسمح هذه النسخة الجديدة من التطبيق بتجربة مستخدم أكثر سلاسة وأكثر كفاءة، حتى على الأجهزة ذات الذاكرة المحدودة. يمكن للمستخدمين الاستفادة من الميزات المتقدمة للتطبيق، مثل إنشاء صور مخصصة والوصول إلى Gemini Live، دون التأثير على أداء أجهزتهم.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='a5c6b2c2-ee86-47ca-983f-63f139e51441' AND locale='ar' AND body='تم إعادة هندسة تطبيق Gemini ليعمل على الأجهزة ذات الذاكرة المحدودة، مما يتيح ميزات مثل Gemini Live وإنشاء صور مخصصة. يمكن للمستخدمين تنزيل التطبيق من Google Play أو استخدامه على الأجهزة التي تم تحميلها مسبقًا من قبل شركاء مثل Transsion. تسمح هذه النسخة الجديدة من التطبيق بتجربة مستخدم أكثر سلاسة وأكثر كفاءة، حتى على الأجهزة ذات الذاكرة المحدودة. يمكن للمستخدمين الاستفادة من الميزات المتقدمة للتطبيق، مثل إنشاء صور مخصصة والوصول إلى Gemini Live، دون التأثير على أداء أجهزتهم.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-a5c6b2c2-ee86-47ca-983f-63f139e51441-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='a5c6b2c2-ee86-47ca-983f-63f139e51441' AND locale='es';
UPDATE content_translations_extra SET body='La aplicación Gemini se ha rediseñado en su arquitectura para funcionar en dispositivos con memoria reducida, ofreciendo así funciones como Gemini Live y la creación de imágenes personalizadas. Los usuarios pueden descargar la aplicación en Google Play o usarla en dispositivos en los que socios como Transsion la han preinstalado. Esta nueva versión de la aplicación permite una experiencia de usuario más fluida y eficiente, incluso en dispositivos con memoria limitada. Los usuarios pueden disfrutar de las funciones avanzadas de la aplicación, como la creación de imágenes personalizadas y el acceso a Gemini Live, sin comprometer el rendimiento de su dispositivo.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='a5c6b2c2-ee86-47ca-983f-63f139e51441' AND locale='es' AND body='La aplicación Gemini ha sido rearquitecturada para funcionar en dispositivos con memoria reducida, ofreciendo así funciones como Gemini Live y la creación de imágenes personalizadas. Los usuarios pueden descargar la aplicación en Google Play o usarla en dispositivos preinstalados por socios como Transsion. Esta nueva versión de la aplicación permite una experiencia de usuario más fluida y eficiente, incluso en dispositivos con memoria limitada. Los usuarios pueden disfrutar de las funciones avanzadas de la aplicación, como la creación de imágenes personalizadas y el acceso a Gemini Live, sin comprometer el rendimiento de su dispositivo.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-a5c6b2c2-ee86-47ca-983f-63f139e51441-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='a5c6b2c2-ee86-47ca-983f-63f139e51441' AND locale='pt';
UPDATE content_translations_extra SET body='O aplicativo Gemini teve sua arquitetura redesenhada para funcionar em dispositivos com memória reduzida, oferecendo assim recursos como Gemini Live e a criação de imagens personalizadas. Os usuários podem baixar o aplicativo no Google Play ou usá-lo em dispositivos nos quais ele já vem instalado por parceiros como a Transsion. Esta nova versão do aplicativo permite uma experiência do usuário mais fluida e mais eficiente, mesmo em dispositivos com memória limitada. Os usuários podem aproveitar os recursos avançados do aplicativo, como a criação de imagens personalizadas e o acesso ao Gemini Live, sem comprometer o desempenho de seus dispositivos.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='a5c6b2c2-ee86-47ca-983f-63f139e51441' AND locale='pt' AND body='O aplicativo Gemini foi re-arquitetado para funcionar em dispositivos com memória reduzida, oferecendo assim recursos como Gemini Live e a criação de imagens personalizadas. Os usuários podem baixar o aplicativo no Google Play ou usá-lo em dispositivos pré-carregados por parceiros como a Transsion. Esta nova versão do aplicativo permite uma experiência do usuário mais fluida e mais eficiente, mesmo em dispositivos com memória limitada. Os usuários podem aproveitar os recursos avançados do aplicativo, como a criação de imagens personalizadas e o acesso ao Gemini Live, sem comprometer o desempenho de seus dispositivos.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-7f2aa80c-004e-4d55-a002-719c3de7bbff-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='7f2aa80c-004e-4d55-a002-719c3de7bbff' AND locale='ar';
UPDATE content_translations SET body='أعلنت المفوضية الأوروبية إطلاق مبادرة RAISE، وهو اختصار لاسم Resource for AI Science in Europe، خلال القمة الأوروبية للذكاء الاصطناعي في العلوم (European AI in Science Summit) التي نُظمت في دبلن. ووفقًا للمفوضية، تهدف هذه المبادرة إلى حشد الالتزامات بشأن الإمكانات التي تتيح تطوير الذكاء الاصطناعي لخدمة العلوم. ولا يعرض المنشور مبادرة RAISE بوصفها منتجًا مكتملًا بالفعل، بل هي مبادرة للدعم والتنسيق بشأن الموارد اللازمة للأعمال العلمية التي تستخدم الذكاء الاصطناعي. وسيتعين متابعة آليات التنفيذ والالتزامات التي يقع عليها الاختيار فعليًا ونتائجها في المنشورات الرسمية اللاحقة للمفوضية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='7f2aa80c-004e-4d55-a002-719c3de7bbff' AND locale='ar' AND body='أعلنت المفوضية الأوروبية إطلاق مبادرة RAISE، وهو اختصار لاسم Resource for AI Science in Europe، خلال قمة الذكاء الاصطناعي في العلوم الأوروبية (European AI in Science Summit) التي نُظمت في دبلن. ووفقًا للمفوضية، تهدف هذه المبادرة إلى حشد الالتزامات بشأن الإمكانات التي تتيح تطوير الذكاء الاصطناعي لخدمة العلوم. ولا يعرض المنشور مبادرة RAISE بوصفها منتجًا مكتملًا بالفعل، بل هي مبادرة للدعم والتنسيق بشأن الموارد اللازمة للأعمال العلمية التي تستخدم الذكاء الاصطناعي. وسيتعين متابعة آليات التنفيذ والالتزامات التي يُعتمد منها فعليًا ونتائجها في المنشورات الرسمية اللاحقة للمفوضية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-7f2aa80c-004e-4d55-a002-719c3de7bbff-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='7f2aa80c-004e-4d55-a002-719c3de7bbff' AND locale='es';
UPDATE content_translations_extra SET excerpt='La Comisión Europea ha lanzado RAISE, una iniciativa destinada a movilizar compromisos para proporcionar los medios necesarios para poner la IA al servicio de la ciencia.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='7f2aa80c-004e-4d55-a002-719c3de7bbff' AND locale='es' AND excerpt='La Comisión Europea ha lanzado RAISE, una iniciativa destinada a movilizar compromisos para dotar de los medios necesarios a la IA al servicio de la ciencia.';
UPDATE content_translations_extra SET body='La Comisión Europea anunció el lanzamiento de RAISE, siglas de Resource for AI Science in Europe, durante la European AI in Science Summit celebrada en Dublín. Según la Comisión, esta iniciativa de movilización de compromisos se centra en los medios que permiten desarrollar la IA al servicio de la ciencia. La publicación no presenta RAISE como un producto ya terminado. Se trata de una iniciativa de apoyo y coordinación en torno a los recursos necesarios para los trabajos científicos que utilizan inteligencia artificial. Habrá que seguir de cerca, en las posteriores publicaciones oficiales de la Comisión, las modalidades de ejecución, los compromisos que finalmente se seleccionen y sus resultados.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='7f2aa80c-004e-4d55-a002-719c3de7bbff' AND locale='es' AND body='La Comisión Europea anunció el lanzamiento de RAISE, siglas de Resource for AI Science in Europe, durante la European AI in Science Summit celebrada en Dublín. Según la Comisión, esta iniciativa de movilización de compromisos se centra en los medios que permiten desarrollar la IA al servicio de la ciencia. La publicación no presenta RAISE como un producto ya terminado. Se trata de una iniciativa de apoyo y coordinación en torno a los recursos necesarios para los trabajos científicos que utilizan inteligencia artificial. Habrá que seguir en las posteriores publicaciones oficiales de la Comisión las modalidades de ejecución, los compromisos que finalmente se adopten y sus resultados.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-c0ff2f41-6c18-48f6-935b-2a1670c4b24b-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale='ar';
UPDATE content_translations SET body='أعلنت ناسا في 23 أكتوبر 2026 نهاية المهمة العلمية لمرصد نيل جيهريلس سويفت. كان القمر الصناعي قد هبط إلى ارتفاع يقل عن 275 كيلومترًا، وكان يتعرض لمقاومة جوية تمنع تلسكوباته من البقاء موجهة نحو أهدافها. أُجري آخر رصد له في 20 أكتوبر. تم إطلاق سويفت في 20 نوفمبر 2004 لمهمة رئيسية مدتها عامين، وظلت منتجة لأكثر من عشرين عامًا. رصدت أكثر من 2000 اندفاع لأشعة غاما وأكثر من 1400 انفجار سوبرنوفا. ساهمت بياناتها في نحو 7000 منشور. سيواصل أرشيفه العام، الذي يبلغ حجمه نحو 12 تيرابايت ويضم أكثر من 1.5 مليون صورة بالأشعة فوق البنفسجية والضوء المرئي، دعم الأبحاث.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale='ar' AND body='أعلنت ناسا في 23 أكتوبر 2026 نهاية المهمة العلمية لمراقبة نيل جيهريلس سويفت. تم إسقاط القمر الصناعي إلى أقل من 275 كيلومترًا من الارتفاع، وكان يتعرض لسحب جوّي يمنع تلسكوباتها من البقاء مركّزة على أهدافها. أُجريت آخر مراقبة لها في 20 أكتوبر. تم إطلاق سويفت في 20 نوفمبر 2004 لمهمة رئيسية مدتها عامين، وظلت منتجة لأكثر من عشرين عامًا. رصدت أكثر من 2000 صدمة جاما وأكثر من 1400 انفجار سوبرنوفا. ساهمت بياناتها في نحو 7000 منشور. ستستمر أرشيفها العامّ بحدود 12 تيرابايت، ويشمل أكثر من 1.5 مليون صورة ألترا-أوكتيف، في تغذية البحث.';
UPDATE content_translations SET summary='أنهت المقاومة الجوية عمليات رصد سويفت. وقد درس المرصد، الذي أُطلق عام 2004، أكثر من 2000 انفجار لأشعة غاما وأنشأ أرشيفًا بحجم يقارب 12 تيرابايت.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale='ar' AND summary='أنهى السحب الجوي عمليات رصد سويفت. وقد درس المرصد، الذي أُطلق عام 2004، أكثر من 2000 انفجار لأشعة غاما وأنشأ أرشيفًا بحجم يقارب 12 تيرابايت.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-c0ff2f41-6c18-48f6-935b-2a1670c4b24b-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale='pt';
UPDATE content_translations_extra SET excerpt='O observatório deixa um grande arquivo público dedicado às explosões de raios gama e ao Universo transitório.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale='pt' AND excerpt='O observatório deixa um grande arquivo público dedicado aos explosões gama e ao Universo transitório.';
UPDATE content_translations_extra SET body='A NASA anunciou em 23 de outubro de 2026 o fim da missão científica do Neil Gehrels Swift Observatory. O satélite, que havia descido a menos de 275 quilômetros de altitude, sofria uma resistência atmosférica que impedia seus telescópios de permanecerem fixos em seus alvos. Sua última observação ocorreu em 20 de outubro. Lançado em 20 de novembro de 2004 para uma missão principal de dois anos, o Swift permaneceu produtivo por mais de vinte anos. Ele observou mais de 2.000 explosões de raios gama e mais de 1.400 explosões de supernovas. Seus dados contribuíram para cerca de 7.000 publicações. Seu arquivo público de cerca de 12 terabytes, contendo mais de 1,5 milhão de imagens ultravioleta-ópticas, continuará alimentando a pesquisa.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='c0ff2f41-6c18-48f6-935b-2a1670c4b24b' AND locale='pt' AND body='A NASA anunciou em 23 de outubro de 2026 o fim da missão científica do Neil Gehrels Swift Observatory. O satélite, descendo para menos de 275 quilômetros de altitude, sofria uma resistência atmosférica que impedia seus telescópios de permanecerem fixos em seus alvos. Sua última observação ocorreu em 20 de outubro. Lançado em 20 de novembro de 2004 para uma missão principal de dois anos, o Swift permaneceu produtivo por mais de vinte anos. Ele observou mais de 2.000 explosões de raios gama e mais de 1.400 explosões de supernovas. Seus dados contribuíram para cerca de 7.000 publicações. Seu arquivo público de cerca de 12 terabytes, contendo mais de 1,5 milhão de imagens ultravioleta-ópticas, continuará alimentando a pesquisa.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-844c9695-d46e-47ec-bae7-0ed8bb8a7183-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='844c9695-d46e-47ec-bae7-0ed8bb8a7183' AND locale='ar';
UPDATE content_translations SET body='عرضت ناسا مراجعة للعمليات المقررة لمركبات الهبوط المأهولة التي تطورها سبيس إكس وبلو أوريجين. ومن المقرر الآن أن تُستخدم مهمة أرتميس الثالثة لاختبار الالتقاء والالتحام، في مدار أرضي منخفض، بين أوريون ونسخ تجريبية من النظامين.

في المهمات القمرية اللاحقة، سيتعين على كل مزود أن يبرهن على أداء مركبة الهبوط الخاصة به دون طاقم قبل أن تمنح ناسا مركبة الهبوط شهادة الاعتماد. وتهدف الوكالة إلى إعادة رواد الفضاء إلى سطح القمر في عام 2028، دون تحديد المزود الذي سيتولى أول عملية هبوط قمري في هذه المرحلة.

يمثل هذا الجدول الزمني هدفًا للبرنامج. وتظل العروض التوضيحية والاختبارات أثناء الطيران والاعتماد مراحل ضرورية قبل تنفيذ مهمة مأهولة إلى سطح القمر.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='844c9695-d46e-47ec-bae7-0ed8bb8a7183' AND locale='ar' AND body='عرضت ناسا مراجعة للعمليات المقررة لمركبات الهبوط المأهولة التي تطورها سبيس إكس وبلو أوريجين. ومن المقرر الآن أن تُستخدم مهمة أرتميس الثالثة لاختبار الالتقاء والالتحام، في مدار أرضي منخفض، بين أوريون ونسخ تجريبية من النظامين.

في المهمات القمرية اللاحقة، سيتعين على كل مزود أن يبرهن على أداء مركبة الهبوط الخاصة به دون طاقم قبل أن تمنحها ناسا شهادة الاعتماد. وتهدف الوكالة إلى إعادة رواد الفضاء إلى سطح القمر في عام 2028، دون تحديد المزود الذي سيتولى أول عملية هبوط قمري في هذه المرحلة.

يمثل هذا الجدول الزمني هدفًا للبرنامج. وتظل العروض التوضيحية والاختبارات أثناء الطيران والاعتماد مراحل ضرورية قبل تنفيذ مهمة مأهولة إلى سطح القمر.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-d9e60819-c965-4049-84fe-cbc42317884e-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='ar';
UPDATE content_translations SET title='إطلاق Playground: أنشئ ألعابًا مخصصة والعبها',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='ar' AND title='تقديم Playground: إنشاء ولعب ألعاب مخصصة';
UPDATE content_translations SET body='أعلنت Google AI عن إطلاق منصة Playground، وهي منصة تجريبية تتيح للمستخدمين إنشاء ولعب ومشاركة ألعاب مخصصة دون أي خبرة برمجية. يعتمد المفهوم على واجهة محادثة حيث يصف اللاعبون أفكار ألعابهم باستخدام مطالب نصية بسيطة. في بضع نقرات، يقوم النظام بإنشاء شخصيات وقواعد وبيئات وآليات اللعب تلقائيًا، مما يوفر تجربة إنشاء متاحة للجميع.

بمجرد بناء اللعبة، يمكن للمستخدمين اختبارها على الفور، تعديلها بطرح أسئلة جديدة أو ضبط المعلمات، ومشاركتها مع الأصدقاء أو نشرها في معرض المجتمع الخاص بـ Playground. يقدم هذا المعرض المتنامي ألعابًا من صنع أعضاء آخرين، مع لوحات ترتيب وألعاب متعددة اللاعبين متاحة في بعض الأنواع. تخضع الألعاب المنشورة لفحوصات أمان متوافقة مع إرشادات مجتمع Google، بالإضافة إلى نظام الإبلاغ من المستخدمين، لضمان بيئة آمنة وترحيبية.

Playground يعمل عبر المتصفح، مما يتيح اللعب على الهاتف أو الكمبيوتر المحمول. يمكن أن تبقى الألعاب خاصة، أو تُشارك عبر رابط، أو تُنشر ليستمتع بها المجتمع بأكمله. يمكن للمستخدمين أيضًا إنشاء ملف تعريف Play Games، اختيار اسم مستعار، متابعة المبدعين المفضلين، والمشاركة في التصنيفات.

للمبدعين الذين يرغبون في التقدم أكثر، تخطط Playground لتكامل مستقبلي مع Unity Spark. يوفر Unity Spark آليات ألعاب احترافية، رسومات ثلاثية الأبعاد عالية الدقة، ومرونة محرك Unity. سيسمح هذا التعاون للمستخدمين بالبدء بمطالبة نصية بسيطة والتطور نحو تجارب غامرة أكثر تعقيدًا، مع البقاء متاحًا عبر Playground.

يتم اختبار Unity Spark حاليًا، مع إصدار بيتا مغلق مقرر قريبًا. ستتوفر الألعاب المصنوعة باستخدام Unity Spark لجميع مستخدمي Playground.

تم إطلاق الخدمة في 7 أكتوبر 2026 في الولايات المتحدة للمستخدمين الذين تبلغ أعمارهم 18 عامًا وما فوق. الوصول إلى الإنشاء متدرج بناءً على مستوى اشتراك Google AI للمستخدم، مع تقديم ميزات إضافية للمشتركين المتميزين.

Playground هو مشروع تجريبي مستمر يواصل التطور بفضل ملاحظات المجتمع. تدعو Google المستخدمين إلى إنشاء ومشاركة وتقديم ملاحظات لتحسين المنصة باستمرار.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='ar' AND body='أعلنت Google AI عن إطلاق منصة Playground، وهي منصة تجريبية تتيح للمستخدمين إنشاء ولعب ومشاركة ألعاب مخصصة دون أي خبرة برمجية. يعتمد المفهوم على واجهة محادثة حيث يصف اللاعبون أفكار ألعابهم باستخدام مطالب نصية بسيطة. في بضع نقرات، يقوم النظام بإنشاء شخصيات وقواعد وبيئات وآليات اللعب تلقائيًا، مما يوفر تجربة إنشاء متاحة للجميع.

بمجرد بناء اللعبة، يمكن للمستخدمين اختبارها على الفور، تعديلها بطرح أسئلة جديدة أو ضبط المعلمات، ومشاركتها مع الأصدقاء أو نشرها في معرض المجتمع الخاص بـ Playground. يقدم هذا المعرض المتنامي ألعابًا من صنع أعضاء آخرين، مع لوحات ترتيب وخيارات لعب متعددة المتحكم في بعض الأنواع. تخضع الألعاب المنشورة لفحوصات أمان متوافقة مع إرشادات مجتمع Google، بالإضافة إلى نظام الإبلاغ من المستخدمين، لضمان بيئة آمنة وترحيبية.

Playground يعمل عبر المتصفح، مما يتيح اللعب على الهاتف أو الكمبيوتر المحمول. يمكن أن تبقى الألعاب خاصة، أو تُشارك عبر رابط، أو تُنشر ليستمتع بها المجتمع بأكمله. يمكن للمستخدمين أيضًا إنشاء ملف تعريف Play Games، اختيار اسم مستعار، متابعة المبدعين المفضلين، والمشاركة في التصنيفات.

للمبدعين الذين يرغبون في التقدم أكثر، تخطط Playground لتكامل مستقبلي مع Unity Spark. يوفر Unity Spark آليات ألعاب احترافية، رسومات ثلاثية الأبعاد عالية الدقة، ومرونة محرك Unity. سيسمح هذا التعاون للمستخدمين بالبدء بمطالبة نصية بسيطة وتطور إلى تجارب غامرة أكثر تعقيدًا، مع البقاء متاحًا عبر Playground.

يتم اختبار Unity Spark حاليًا، مع إصدار بيتا مغلق مقرر قريبًا. ستتوفر الألعاب المصنوعة باستخدام Unity Spark لجميع مستخدمي Playground.

تم إطلاق الخدمة في 7 أكتوبر 2026 في الولايات المتحدة للمستخدمين الذين تبلغ أعمارهم 18 عامًا وما فوق. الوصول إلى الإنشاء متدرج بناءً على مستوى اشتراك Google AI للمستخدم، مع تقديم ميزات إضافية للمشتركين المتميزين.

Playground هو مشروع تجريبي مستمر يواصل التطور بفضل ملاحظات المجتمع. تدعو Google المستخدمين إلى إنشاء ومشاركة وتقديم ملاحظات لتحسين المنصة باستمرار.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-d9e60819-c965-4049-84fe-cbc42317884e-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='es';
UPDATE content_translations_extra SET body='Google AI anunció el lanzamiento de Playground, una plataforma experimental que permite a los usuarios crear, jugar y compartir juegos personalizados sin ninguna experiencia de programación. El concepto se basa en una interfaz conversacional donde los jugadores describen sus ideas de juego con instrucciones de texto simples. Con unos pocos clics, el sistema genera automáticamente personajes, reglas, entornos y mecánicas de juego, ofreciendo así una experiencia de creación accesible a todos.

Una vez creado el juego, los usuarios pueden probarlo de inmediato, modificarlo haciendo nuevas preguntas o ajustando los parámetros, y compartirlo con sus amigos o publicarlo en la galería comunitaria de Playground. Esta galería en crecimiento ofrece juegos creados por otros miembros, con clasificaciones y juegos multijugador disponibles en algunos géneros. Los juegos publicados están sujetos a controles de seguridad alineados con las directrices comunitarias de Google, así como a un sistema de denuncias por parte de los usuarios, para garantizar un entorno seguro y acogedor.

Playground es accesible a través de un navegador web, lo que permite jugar en un teléfono o un ordenador portátil. Los juegos pueden permanecer privados, compartirse mediante un enlace o publicarse para que toda la comunidad pueda jugarlos. Los usuarios también pueden crear un perfil de Play Games, elegir un nombre de usuario, seguir a sus creadores favoritos y participar en las clasificaciones.

Para los creadores que deseen ir más lejos, Playground prevé una próxima integración con Unity Spark. Unity Spark ofrece mecánicas de juego profesionales, gráficos 3D de alta fidelidad y la flexibilidad del motor Unity. Esta colaboración permitiría a los usuarios comenzar con una instrucción de texto simple y evolucionar hacia experiencias inmersivas más complejas, que seguirían siendo accesibles a través de Playground.

Unity Spark está actualmente en fase de prueba, con una versión beta cerrada prevista próximamente. Los juegos desarrollados con Unity Spark estarán disponibles para todos los usuarios de Playground.

El servicio se lanzó el 7 de octubre de 2026 en Estados Unidos para usuarios de 18 años o más. El acceso a la creación varía en función del nivel de suscripción de Google AI del usuario, con funciones adicionales para los suscriptores premium.

Playground es un proyecto experimental que sigue evolucionando gracias a los comentarios de la comunidad. Google invita a los usuarios a crear, compartir y aportar comentarios para mejorar continuamente la plataforma.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='es' AND body='El navegador de Google AI ha anunciado el lanzamiento de Playground, una plataforma experimental que permite a los usuarios crear, jugar y compartir juegos personalizados sin ninguna experiencia de codificación. El concepto se basa en una interfaz de conversación donde los jugadores describen sus ideas de juego con invitaciones de texto simples. Con unos pocos clics, el sistema genera automáticamente personajes, reglas, entornos y mecanismos de juego a través de Playground, ofreciendo así una experiencia creativa accesible a todos. Una vez que se crea el juego, los usuarios pueden probarlo de inmediato, editarlo mediante preguntas nuevas o ajustar los parámetros, y compartirlo con sus amigos, entornos y mecanismos de juego comunitarios. Esta galería creciente ofrece juegos creados por otros miembros, con clasificaciones y juegos multijugador disponibles en algunos géneros públicos.

Para los creadores que deseen ir más lejos, Playground prevé una próxima integración con Unity Spark. Unity Spark ofrece mecanismos de juego profesionales, gráficos 3D de alta fidelidad y la flexibilidad del motor Unity. Esta colaboración permitirá a los usuarios comenzar con una invitación de texto simple y evolucionar hacia experiencias inmersivas más complejas, al tiempo que permanece accesible a través de Playground. Unity Spark está actualmente en fase de prueba, con una versión beta cerrada prevista en el futuro. Los juegos desarrollados con Unity Spark estarán disponibles para todos los usuarios de Playground. El servicio fue lanzado el 7 de octubre de 2026 en Estados Unidos para usuarios mayores de 18 años. El acceso a la creación se diferencia en función del nivel de suscripción de Google AI del usuario, ofreciendo funciones adicionales a los usuarios de Playground. Play es una plataforma';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-d9e60819-c965-4049-84fe-cbc42317884e-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='pt';
UPDATE content_translations_extra SET body='O Google AI anunciou o lançamento do Playground, uma plataforma experimental que permite aos usuários criar, jogar e compartilhar jogos personalizados sem nenhuma experiência de programação. O conceito baseia-se em uma interface de conversação em que os jogadores descrevem suas ideias de jogo usando instruções de texto simples. Em alguns cliques, o sistema gera automaticamente personagens, regras, ambientes e mecânicas de jogo, oferecendo assim uma experiência de criação acessível a todos.

Uma vez criado o jogo, os usuários podem testá-lo imediatamente, modificá-lo fazendo novas perguntas ou ajustando os parâmetros e compartilhá-lo com seus amigos ou publicá-lo na galeria comunitária do Playground. Essa galeria em crescimento oferece jogos criados por outros membros, com classificações e jogos multijogador disponíveis em alguns gêneros. Os jogos publicados estão sujeitos a verificações de segurança alinhadas às diretrizes comunitárias do Google, bem como a um sistema de denúncias pelos usuários, para garantir um ambiente seguro e acolhedor.

O Playground pode ser acessado por um navegador web, permitindo jogar em um telefone ou laptop. Os jogos podem permanecer privados, ser compartilhados por meio de um link ou ser publicados para que toda a comunidade possa jogá-los. Os usuários também podem criar um perfil do Play Games, escolher um pseudônimo, seguir seus criadores favoritos e participar das classificações.

Para os criadores que desejam ir mais longe, o Playground prevê uma próxima integração com o Unity Spark. O Unity Spark oferece mecânicas de jogo profissionais, gráficos 3D de alta fidelidade e a flexibilidade do motor Unity. Esta colaboração permitiria que os usuários começassem com uma simples instrução de texto e evoluíssem para experiências imersivas mais complexas, que permaneceriam acessíveis pelo Playground.

O Unity Spark está atualmente em fase de teste, com uma versão beta fechada prevista em breve. Os jogos desenvolvidos com o Unity Spark estarão disponíveis para todos os usuários do Playground.

O serviço foi lançado em 7 de outubro de 2026 nos Estados Unidos para usuários com 18 anos ou mais. O acesso à criação varia de acordo com o nível de assinatura do Google AI do usuário, oferecendo recursos adicionais aos assinantes premium.

O Playground é um projeto experimental que continua evoluindo graças ao feedback da comunidade. O Google convida os usuários a criar, compartilhar e fornecer comentários para melhorar continuamente a plataforma.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='d9e60819-c965-4049-84fe-cbc42317884e' AND locale='pt' AND body='O Google criador de computadores anunciou o lançamento de Playground, uma plataforma experimental que permite aos usuários criar, jogar e compartilhar jogos personalizados sem nenhuma experiência de codificação. O conceito baseia-se em uma interface de conversação onde os jogadores descrevem suas ideias de jogo usando convites de texto simples. Em alguns cliques, o sistema gera automaticamente personagens, regras, ambientes e mecanismos de jogo personalizados, oferecendo assim uma experiência de criação acessível a todos. Uma vez que o jogo é criado, os usuários podem testá-lo imediatamente, modificá-lo fazendo novas perguntas ou ajustando os parâmetros, e compartilhá-lo com seus amigos, ambientes e mecanismos de jogo da comunidade do Playground. Esta galeria crescente oferece jogos favoritos criados por outros membros, com classificações e jogos multi

Para os criadores que desejam ir mais longe, o Playground prevê uma próxima integração com o Unity Spark. O Unity Spark oferece mecanismos de jogo profissionais, gráficos 3D de alta fidelidade e a flexibilidade do motor Unity. Esta colaboração permitiria que os usuários começassem com um simples convite de texto e evoluíssem para experiências mais imersivas, enquanto permanecessem acessíveis através do Playground. O Unity Spark está atualmente em fase de teste, com uma versão beta fechada prevista em breve. Os jogos desenvolvidos com o Unity Spark estarão disponíveis para todos os usuários do Playground. O serviço foi lançado em 7 de outubro de 2026 nos Estados Unidos para usuários com 18 anos ou mais. O acesso à criação é diferenciado de acordo com o nível de assinatura do usuário do Google AI, ofer';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-batteries-iea-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-batteries-iea' AND locale='ar';
UPDATE content_translations SET body='## سوق أصبح جزءًا من البنية التحتية

تقدّر وكالة الطاقة الدولية في استعراضها لعام 2026 أن السوق العالمية لبطاريات أيونات الليثيوم تجاوزت 150 مليار دولار في 2025. ولا يقتصر هذا الرقم على الإلكترونيات الاستهلاكية، فقد أصبحت هذه البطاريات مهمة للمركبات الكهربائية ومرونة الشبكات ومراكز البيانات والطائرات المسيّرة والروبوتات.

## سلسلة من الابتكارات الدولية

تذكّر الوكالة بأن بطاريات أيونات الليثيوم لم تنشأ في مختبر واحد. فقد وُضعت أسسها العلمية في عدة بلدان بعد صدمة النفط في 1973-1974، قبل أن تُسوّق في الإلكترونيات اليابانية المحمولة في أوائل تسعينيات القرن العشرين. ثم غيّر الإنتاج واسع النطاق والتعلم الصناعي والطلب على المركبات الكهربائية حجم السوق.

## لماذا لا تكفي التكلفة؟

أتاح انخفاض أسعار الخلايا استخدامات جديدة، لكن البطارية تظل نظامًا تتكامل فيه المواد والتصنيع وإلكترونيات القدرة والبرمجيات والربط بالشبكة والسلامة. وفي الشبكات، تعتمد قيمتها أيضًا على قدرتها ومدة تفريغها وتوقيت توافر الكهرباء. لذلك لا تكفي القدرة المعلنة بالغيغاواط ساعة وحدها للإجابة عن سؤال القدرة على الصمود.

## تركز يكتسب أهمية استراتيجية

يرافق نمو السوق تركز في سلاسل الإمداد. وتشير الوكالة خصوصًا إلى وزن الصين في تصنيع البطاريات والمركبات الكهربائية. وقد يساعد هذا التركز على خفض التكاليف بفضل وفورات الحجم، لكنه يعرّض المشترين أيضًا للاعتماد الصناعي ومخاطر المواد الخام وخيارات السياسة التجارية.

## ما الذي لا يكشفه رقم 150 مليارًا؟

لا تقيس قيمة السوق عمر المنتجات أو إعادة تدويرها أو أثر كل تركيب كيميائي. ولفهم الإعلانات الصناعية، ينبغي النظر إلى التقنية ومكان الإنتاج والاستخدام المقصود والقدرة على استعادة المواد معًا. عندها تصبح قصة بطاريات أيونات الليثيوم مدخلًا مفيدًا لفهم تحول الطاقة، لا مجرد مؤشر للسوق.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='ar' AND body='## سوق تحوّلت إلى بنية تحتية

تقدّر وكالة الطاقة الدولية، في حصيلتها لعام 2026، أن السوق العالمية لبطاريات ليثيوم أيون تجاوزت 150 مليار دولار في عام 2025. ولا يقتصر هذا الرقم على الإلكترونيات الاستهلاكية، فقد أصبحت هذه البطاريات مهمة للمركبات الكهربائية ومرونة الشبكات ومراكز البيانات والطائرات المسيّرة والروبوتات.

## سلسلة من الابتكارات الدولية

تذكّر وكالة الطاقة الدولية بأن بطاريات ليثيوم أيون لم تنشأ في مختبر واحد. فقد وُضعت الأسس العلمية في عدة بلدان بعد صدمة النفط في 1973-1974، قبل أن تُطرح تجاريًا في الأجهزة الإلكترونية اليابانية المحمولة في أوائل العقد الذي بدأ عام 1990. ثم غيّر الإنتاج واسع النطاق والتعلّم الصناعي والطلب على المركبات الكهربائية حجم السوق.

## لماذا لا تكفي التكلفة

أتاح انخفاض أسعار الخلايا استخدامات جديدة، لكن البطارية تظل نظامًا تتضافر فيه أهمية المواد والتصنيع وإلكترونيات القدرة والبرمجيات والربط والسلامة. وفي الشبكات، تعتمد قيمتها أيضًا على قدرتها الكهربائية ومدة تفريغها والتوقيت الذي تتوفر فيه الكهرباء. ولذلك فإن السعة المعلنة بالغيغاواط ساعة لا تجيب وحدها عن سؤال يتعلق بالقدرة على الصمود.

## تركز يكتسب أهمية استراتيجية

يرافق نمو السوق تركز في سلاسل الإمداد. وتشير وكالة الطاقة الدولية على وجه الخصوص إلى ثقل الصين في تصنيع البطاريات والمركبات الكهربائية. وقد يساعد هذا التركز على خفض التكاليف بفضل وفورات الحجم، لكنه يعرّض المشترين أيضًا لمخاطر الاعتماد الصناعي وأسواق المواد الخام وخيارات السياسة التجارية.

## ما لا يقوله رقم 150 مليارًا

لا تقيس قيمة السوق عمر المنتجات أو إعادة تدويرها أو أثر كل تركيبة كيميائية. ولفهم الإعلانات الصناعية، ينبغي النظر في التكنولوجيا وموقع الإنتاج والاستخدام المقصود والقدرة على استرداد المواد معًا. وعندئذ فقط تصبح قصة ليثيوم أيون مدخلًا مفيدًا لفهم تحول الطاقة، بدلًا من أن تكون مجرد مؤشر على السوق.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-batteries-iea-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-batteries-iea' AND locale='en';
UPDATE content_translations SET title='Lithium-ion: how an international research effort became a $150 billion market',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='en' AND title='Lithium-ion: how an international research became a $150 billion market';
UPDATE content_translations SET excerpt='Lithium-ion batteries have moved beyond consumer electronics. The IEA describes them as key infrastructure whose value also depends on supply chains, the grid, and recycling.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='en' AND excerpt='The IEA traces five decades of innovations, industrial policies, and large-scale production behind the modern battery.';
UPDATE content_translations SET body='## A market that became infrastructure

In its 2026 review, the International Energy Agency estimates that the global market for lithium-ion batteries exceeded $150 billion in 2025. The figure is not just about consumer electronics: these batteries have become important for electric vehicles, grid flexibility, data centers, drones, and robotics.

## A chain of international innovations

The IEA points out that lithium-ion did not originate in a single laboratory. The scientific foundations were established in several countries after the oil shock of 1973-1974, before commercialization in Japanese portable electronics in the early 1990s. Large-scale production, industrial learning, and demand for electric vehicles then changed the scale of the market.

## Why cost is not enough

The fall in cell prices made new uses possible, but a battery remains a system: materials, manufacturing, power electronics, software, grid connection, and safety all matter together. In grids, its value also depends on its power, its discharge duration, and when the electricity is available. A capacity stated in gigawatt-hours therefore cannot, on its own, answer a question about resilience.

## A concentration becoming strategic

The growth of the market is accompanied by concentrated supply chains. The IEA highlights China''s weight in battery and electric-vehicle manufacturing. This concentration can reduce costs through economies of scale, but it also exposes buyers to industrial dependencies, raw-material risks, and trade-policy choices.

## What the $150 billion figure does not tell us

The market value measures neither product lifespan, nor recycling, nor the impact of each battery chemistry. To interpret industrial announcements, one must consider the technology, production location, intended use, and ability to recover materials together. Only then does the story of lithium-ion become a useful way to understand the energy transition, rather than simply a market indicator.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='en' AND body='In an analysis published on September 7, 2026, the International Energy Agency estimates that the global market for lithium-ion batteries exceeds $150 billion.

These batteries are now used in electric vehicles, grids, data centers, drones, and robotics.

The story told by the IEA is international.

The scientific foundations were developed in universities and public laboratories in the United States, Europe, and Japan after the oil shock of 1973-1974.

The first commercial success then came from Japanese portable electronics in the early 1990s.

The cost decline changed the scale of the market.

According to the agency, the global annual demand for batteries in 2025 was almost a thousand times higher than in 2000, while the average price of cells had fallen by 97% over the same period.

The industrial geography has also shifted.

The IEA attributes more than 70% of global electric-vehicle production and 85% of lithium-ion battery production to China.

The two leading Chinese manufacturers alone account for more than half of global production.

The agency draws a cautious lesson: scientific excellence alone is not enough to create a competitive industry.

It must be associated with a predictable demand, patient capital, precision manufacturing, and a policy followed over time.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-batteries-iea-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-batteries-iea' AND locale='es';
UPDATE content_translations_extra SET excerpt='Las baterías de ion de litio han superado la etapa de la electrónica de consumo: la AIE las describe como una infraestructura clave cuyo valor depende también de las cadenas de suministro, la red y el reciclaje.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='es' AND excerpt='La IEA remonta cinco décadas de innovaciones, políticas industriales y producción a gran escala detrás de la batería moderna.';
UPDATE content_translations_extra SET body='## Un mercado convertido en infraestructura

En su balance de 2026, la Agencia Internacional de la Energía estima que el mercado mundial de baterías de ion de litio superó los 150 mil millones de dólares en 2025. La cifra no se refiere solo a la electrónica de consumo: estas baterías se han vuelto importantes para los vehículos eléctricos, la flexibilidad de las redes, los centros de datos, los drones y la robótica.

## Una cadena de innovaciones internacionales

La AIE recuerda que el ion de litio no nació en un solo laboratorio. Las bases científicas se establecieron en varios países después de la crisis del petróleo de 1973-1974, antes de su comercialización en la electrónica portátil japonesa a principios de los años 1990. La producción a gran escala, el aprendizaje industrial y la demanda de vehículos eléctricos cambiaron después la escala del mercado.

## Por qué el coste no basta

La bajada del precio de las celdas hizo posibles nuevos usos, pero una batería sigue siendo un sistema: los materiales, la fabricación, la electrónica de potencia, el software, la conexión y la seguridad importan en conjunto. En las redes, su valor depende también de su potencia, de la duración de su descarga y del momento en que la electricidad está disponible. Por tanto, una capacidad anunciada en gigavatios hora no responde por sí sola a una cuestión de resiliencia.

## Una concentración que se vuelve estratégica

El crecimiento del mercado va acompañado de cadenas de suministro concentradas. La AIE señala en particular el peso de China en la fabricación de baterías y vehículos eléctricos. Esta concentración puede reducir los costes gracias a las economías de escala, pero también expone a los compradores a dependencias industriales, a riesgos ligados a las materias primas y a las decisiones de política comercial.

## Lo que no dice la cifra de 150 mil millones

El valor del mercado no mide la vida útil de los productos, ni su reciclaje, ni el impacto de cada composición química. Para interpretar los anuncios industriales, hay que considerar conjuntamente la tecnología, la ubicación de la producción, el uso previsto y la capacidad de recuperar los materiales. Solo así la historia del ion de litio se convierte en una forma útil de comprender la transición energética, en lugar de ser un simple indicador de mercado.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='es' AND body='En un análisis publicado el 7 de septiembre de 2026, la Agencia Internacional de Energía estima que el mercado mundial de baterías de ion de litio supera los 150 mil millones de dólares. Estas baterías se utilizan ahora en vehículos eléctricos, redes, centros de datos, drones y robótica. La historia contada por la AIE es internacional. Las bases científicas se desarrollaron en universidades y laboratorios públicos en Estados Unidos, Europa y Japón después del choque petrolero de 1973-1974. El primer éxito comercial luego vino de la electrónica portátil japonesa a principios de los años 1990. La caída de los costos cambió la escala del mercado. Según la agencia, la demanda anual mundial de baterías en 2025 era casi mil veces superior a la de 2000, mientras que el precio medio de las celdas había bajado un 97 % en el mismo período. La geografía industrial también cambió. La AIE atribuye a China más del 70 % de la producción mundial de coches eléctricos y el 85 % de la de baterías de ion de litio. Los dos principales fabricantes chinos representan por sí solos más de la mitad de la producción mundial. La agencia extrae una lección prudente: la excelencia científica no basta para crear una industria competitiva.

Debe estar asociada a una demanda previsible, a capitales pacientes, a una fabricación de precisión y a una política seguida a lo largo del tiempo.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-batteries-iea-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-batteries-iea' AND locale='pt';
UPDATE content_translations_extra SET excerpt='As baterias de íon de lítio superaram a etapa da eletrônica de consumo: a AIE as descreve como uma infraestrutura essencial cujo valor também depende das cadeias de suprimentos, da rede e da reciclagem.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='pt' AND excerpt='A IEA retrata cinco décadas de inovações, políticas industriais e produção em grande escala por trás da bateria moderna.';
UPDATE content_translations_extra SET body='## Um mercado que se tornou infraestrutura

Em seu balanço de 2026, a Agência Internacional de Energia estima que o mercado mundial de baterias de íon de lítio ultrapassou 150 bilhões de dólares em 2025. O número não se refere apenas à eletrônica de consumo: essas baterias se tornaram importantes para os veículos elétricos, a flexibilidade das redes, os centros de dados, os drones e a robótica.

## Uma cadeia de inovações internacionais

A AIE lembra que o íon de lítio não nasceu em um único laboratório. As bases científicas foram estabelecidas em vários países após o choque do petróleo de 1973-1974, antes da comercialização na eletrônica portátil japonesa no início da década de 1990. A produção em grande escala, a aprendizagem industrial e a demanda por veículos elétricos mudaram depois a escala do mercado.

## Por que o custo não basta

A queda do preço das células tornou possíveis novos usos, mas uma bateria continua sendo um sistema: materiais, fabricação, eletrônica de potência, software, conexão e segurança importam em conjunto. Nas redes, seu valor também depende de sua potência, da duração da descarga e do momento em que a eletricidade está disponível. Uma capacidade anunciada em gigawatts-hora, portanto, não responde sozinha a uma questão de resiliência.

## Uma concentração que se torna estratégica

O crescimento do mercado é acompanhado por cadeias de suprimentos concentradas. A AIE destaca especialmente o peso da China na fabricação de baterias e veículos elétricos. Essa concentração pode reduzir os custos graças às economias de escala, mas também expõe os compradores a dependências industriais, a riscos ligados às matérias-primas e às escolhas de política comercial.

## O que o número de 150 bilhões não diz

O valor do mercado não mede a vida útil dos produtos, nem sua reciclagem, nem o impacto de cada composição química. Para interpretar os anúncios industriais, é preciso considerar conjuntamente a tecnologia, a localização da produção, o uso previsto e a capacidade de recuperar os materiais. Só assim a história do íon de lítio se torna uma forma útil de compreender a transição energética, em vez de ser apenas um indicador de mercado.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-batteries-iea' AND locale='pt' AND body='Em uma análise publicada em 7 de setembro de 2026, a Agência Internacional de Energia estima que o mercado mundial de baterias de íon de lítio ultrapassa 150 bilhões de dólares.

Essas baterias são agora usadas em veículos elétricos, redes, centros de dados, drones e robótica.

A história contada pela AIE é internacional.

As bases científicas foram desenvolvidas em universidades e laboratórios públicos nos Estados Unidos, na Europa e no Japão após o choque petrolífero de 1973-1974.

O primeiro sucesso comercial veio então da eletrônica portátil japonesa no início da década de 1990.

A queda dos custos mudou a escala do mercado.

Segundo a agência, a demanda anual mundial de baterias em 2025 era quase mil vezes superior à de 2000, enquanto o preço médio das células caiu 97 % no mesmo período.

A geografia industrial também mudou.

A AIE atribui à China mais de 70 % da produção mundial de carros elétricos e 85 % da produção de baterias de íon de lítio.

Os dois principais fabricantes chineses representam, por si só, mais da metade da produção mundial.

A agência tira uma lição prudente: a excelência científica não basta para criar uma indústria competitiva.

Ela deve ser associada a uma demanda previsível, capital paciente, fabricação de precisão e uma política mantida ao longo do tempo.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-4853d0be-7756-4739-b996-4451b43372c5-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='ar';
UPDATE content_translations SET body='تحتوي وحدة SAML Mendix من سيمنز على ثغرة في المصادقة قد تسمح للمهاجم البعيد غير المصادق عليه بالوصول دون إذن عن طريق تكرار تأكيد SAML صالح في تدفقات المصادقة التي يبدأها IdP. الإصدارات التالية من وحدة SAML Mendix من سيمنز متأثرة : Mendix SAML (متوافق مع Mendix 10) vers:intdot/<4.2.4, Mendix SAML (متوافق مع Mendix 11) vers:intdot/<4.2.4, Mendix SAML (متوافق مع Mendix 9) <3.6.29.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='ar' AND body='يحتوي وحدة SAML Mendix من سيمنز على ثغرة في المصادقة قد تسمح للمهاجم البعيد غير المصادق عليه بالوصول دون إذن عن طريق تكرار تأكيد SAML صالح في تدفقات المصادقة التي يبدأها IdP. الإصدارات التالية من وحدة SAML Mendix من سيمنز متأثرة : Mendix SAML (متوافق مع Mendix 10) vers:intdot/<4.2.4, Mendix SAML (متوافق مع Mendix 11) vers:intdot/<4.2.4, Mendix SAML (متوافق مع Mendix 9) vers:intdot/<3.6.29.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-4853d0be-7756-4739-b996-4451b43372c5-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='en';
UPDATE content_translations SET body='The Siemens Mendix SAML module contains an authentication vulnerability that could allow an unauthenticated remote attacker to gain unauthorized access by replaying a valid SAML assertion in IdP-initiated authentication flows. The following versions of the Siemens Mendix SAML module are affected: Mendix SAML (Mendix 10 compatible) vers:intdot/<4.2.4, Mendix SAML (Mendix 11 compatible) vers:intdot/<4.2.4, Mendix SAML (Mendix 9 compatible) <3.6.29.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='en' AND body='The Siemens Mendix SAML module contains an authentication vulnerability that could allow an unauthenticated remote attacker to gain unauthorized access by replaying a valid SAML assertion in IdP-initiated authentication flows. The following versions of the Siemens Mendix SAML module are affected: Mendix SAML (Mendix 10 compatible) vers:intdot/<4.2.4, Mendix SAML (Mendix 11 compatible) vers:intdot/<4.2.4, Mendix SAML (Mendix 9 compatible) vers:intdot/<3.6.29.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-4853d0be-7756-4739-b996-4451b43372c5-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='es';
UPDATE content_translations_extra SET body='El módulo SAML Mendix de Siemens contiene una vulnerabilidad de autenticación que podría permitir a un atacante remoto no autenticado acceder sin autorización reproduciendo una aserción SAML válida en los flujos de autenticación iniciados por IdP. Las versiones siguientes del módulo SAML Mendix de Siemens están afectadas: Mendix SAML (compatible con Mendix 10) vers:intdot/<4.2.4, Mendix SAML (compatible con Mendix 11) vers:intdot/<4.2.4, Mendix SAML (compatible con Mendix 9) <3.6.29.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='es' AND body='El módulo SAML Mendix de Siemens contiene una vulnerabilidad de autenticación que podría permitir a un atacante remoto no autenticado acceder sin autorización repitiendo una afirmación SAML válida en los flujos de autenticación iniciados por IdP. Las versiones siguientes del módulo SAML Mendix de Siemens están afectadas: Mendix SAML (compatible con Mendix 10) vers:intdot/<4.2.4, Mendix SAML (compatible con Mendix 11) vers:intdot/<4.2.4, Mendix SAML (compatible con Mendix 9) vers:intdot/<3.6.29.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-4853d0be-7756-4739-b996-4451b43372c5-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='pt';
UPDATE content_translations_extra SET body='O módulo SAML Mendix da Siemens contém uma vulnerabilidade de autenticação que pode permitir que um atacante remoto não autenticado acesse sem autorização reutilizando uma asserção SAML válida nos fluxos de autenticação iniciados pelo IdP. As seguintes versões do módulo SAML Mendix da Siemens são afetadas: Mendix SAML (compatível com Mendix 10) vers:intdot/<4.2.4, Mendix SAML (compatível com Mendix 11) vers:intdot/<4.2.4, Mendix SAML (compatível com Mendix 9) <3.6.29.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='4853d0be-7756-4739-b996-4451b43372c5' AND locale='pt' AND body='O módulo SAML Mendix da Siemens contém uma vulnerabilidade de autenticação que pode permitir que um atacante remoto não autenticado acesse sem autorização repetindo uma asserção SAML válida nos fluxos de autenticação iniciados pelo IdP. As versões seguintes do módulo SAML Mendix da Siemens são afetadas: Mendix SAML (compatível com Mendix 10) vers:intdot/<4.2.4, Mendix SAML (compatível com Mendix 11) vers:intdot/<4.2.4, Mendix SAML (compatível com Mendix 9) vers:intdot/<3.6.29.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-cb74cb8a-d458-48d4-add1-778ea07c63d1-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='ar';
UPDATE content_translations SET body='تلعب ناسا دورًا حاسمًا في مهمة استكشاف أقمار المريخ (MMX) التابعة لوكالة الفضاء اليابانية (JAXA). الهدف الأساسي للمهمة هو توصيف أقمار المريخ، فوبوس وديموس، وتحديد أصولهما وإعادة عينة من فوبوس إلى الأرض.

ستُطلق مركبة MMX من مركز تانغاشيما الفضائي في اليابان في الساعة 3:41 م بتوقيت شرق الولايات المتحدة (EDT) يوم الاثنين 19 أكتوبر 2026 (4:41 ص بتوقيت اليابان (JST) يوم الثلاثاء 20 أكتوبر 2026). بعد وصولها إلى المريخ في أغسطس 2027، ستبدأ مسحًا تفصيليًا للقمرين. لن يتم جمع عينة من سطح فوبوس قبل ديسمبر 2028، وسيتم إرجاع العينة إلى الأرض في عام 2031.

مساهمات ناسا متعددة الجوانب. جهاز MEGANE، الذي طوره مختبر الفيزياء التطبيقية بجامعة جونز هوبكنز، سيُركب على أحد أرجل المركبة. سيقيس النيوترونات وأشعة غاما المنبعثة من سطح فوبوس لتحديد تركيبه الكيميائي وتقديم أدلة على أصوله.

كما توفر ناسا جهاز P‑Sampler الهوائي، وهو تجربة تقنية طورتها شركة Honeybee Robotics التابعة لشركة Blue Origin. يجمع هذا النظام مواد سطحية باستخدام انفجارات نيتروجين عالي الضغط، ويكمل جهاز C‑Sampler من JAXA الذي يستخرج نوى بعمق بضع بوصات.

بالإضافة إلى ذلك، توفر ناسا دعمًا في الاتصالات والملاحة عبر شبكة الفضاء العميق، وتمول العلماء الأمريكيين في فريق العلم الخاص بمهمة MMX. ستقوم ناسا بتخزين حوالي 15 ٪ من العينة المسترجعة في مختبر المواد الفضائية في مركز جونسون في هيوستن، مما يجعلها متاحة للبحث لعدة عقود.

أبرز قادة ناسا أهمية هذه الشراكة. قالت نيكى فوكس، المسؤولة المساعدة في إدارة مهام العلوم، إن شراكة حفظ العينة بين ناسا وJAXA ذات قيمة كبيرة. وأضاف توم ستاتلر، مدير برنامج MMX، أن فهم أصول فوبوس وديموس سيسلط الضوء على تاريخ تشكّل الكواكب الداخلية.

تم تمويل هذه المهمة بموجب برنامج Discovery التابع لناسا، الذي يديره مركز مارشال للرحلات الفضائية، وتمثل تقدمًا كبيرًا للعلوم الكوكبية وتفتح الطريق لاستكشاف المريخ البشري في المستقبل.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='ar' AND body='تلعب ناسا دورًا حاسمًا في مهمة استكشاف أقمار المريخ (MMX) التابعة لوكالة الفضاء اليابانية (JAXA). الهدف الأساسي للمهمة هو توصيف أقمار المريخ، فوبوس وديموس، وتحديد أصولهما وإعادة عينة من فوبوس إلى الأرض.

سيطلق مركبة MMX من مركز تانغاشيما الفضائي في اليابان في الساعة 3:41 م بتوقيت شرق الولايات المتحدة (EDT) يوم الاثنين 19 أكتوبر 2026 (4:41 ص بتوقيت اليابان (JST) يوم الثلاثاء 20 أكتوبر 2026). بعد وصولها إلى المريخ في أغسطس 2027، ستبدأ مسحًا تفصيليًا للأقمار الاثنين. لن يتم جمع عينة من سطح فوبوس قبل ديسمبر 2028، وسيتم إرجاع العينة إلى الأرض في عام 2031.

مساهمات ناسا متعددة الجوانب. جهاز MEGANE، الذي طوره مختبر الفيزياء التطبيقية بجامعة جونز هوبكنز، سيُركب على أحد أرجل المركبة. سيقيس النيوترونات وأشعة غاما المنبعثة من سطح فوبوس لتحديد تركيبه الكيميائي وتقديم أدلة على أصوله.

كما توفر ناسا جهاز P‑Sampler الهوائي، وهو تجربة تقنية طورتها شركة Honeybee Robotics التابعة لشركة Blue Origin. يجمع هذا النظام مواد سطحية باستخدام انفجارات نيتروجين عالي الضغط، ويكمل جهاز C‑Sampler من JAXA الذي يستخرج نوى بعمق بضع بوصات.

بالإضافة إلى ذلك، توفر ناسا دعمًا في الاتصالات والملاحة عبر شبكة الفضاء العميق، وتمول العلماء الأمريكيين في فريق العلم الخاص بمهمة MMX. ستقوم ناسا بتخزين حوالي 15 ٪ من العينة المسترجعة في مختبر المواد الفضائية في مركز جونسون في هيوستن، مما يجعلها متاحة للبحث لعدة عقود.

أبرز قادة ناسا أهمية هذه الشراكة. قالت نيكى فوكس، المسؤولة المساعدة في إدارة مهام العلوم، إن شراكة حفظ العينة بين ناسا وJAXA ذات قيمة كبيرة. وأضاف توم ستاتلر، مدير برنامج MMX، أن فهم أصول فوبوس وديموس سيسلط الضوء على تاريخ الكواكب الداخلية.

تم تمويل هذه المهمة بموجب برنامج Discovery التابع لناسا، الذي يديره مركز مارشال للرحلات الفضائية، وتمثل تقدمًا كبيرًا للعلوم الكوكبية وتفتح الطريق لاستكشاف المريخ البشري في المستقبل.';
UPDATE content_translations SET summary='تقدم ناسا جهاز MEGANE وجهاز أخذ العينات الهوائي P‑Sampler، وتوفر دعم شبكة الفضاء العميق، وتمول العلماء الأمريكيين. ستطلق المهمة في 19 أكتوبر 2026، وتصل إلى المريخ في أغسطس 2027، وتجمع العينة في ديسمبر 2028، وتعيدها إلى الأرض في 2031.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='ar' AND summary='تقدم ناسا جهاز MEGANE والمصباح الهوائي P‑Sampler، وتوفر دعم شبكة الفضاء العميق، وتمول العلماء الأمريكيين. ستطلق المهمة في 19 أكتوبر 2026، وتصل إلى المريخ في أغسطس 2027، وتجمع العينة في ديسمبر 2028، وتعيدها إلى الأرض في 2031.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-cb74cb8a-d458-48d4-add1-778ea07c63d1-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='en';
UPDATE content_translations SET body='NASA is playing a pivotal role in the Martian Moons eXploration (MMX) mission of the Japan Aerospace Exploration Agency (JAXA). The mission’s primary goal is to characterize Mars’ moons, Phobos and Deimos, determine their origins, and return a sample of Phobos to Earth.

The MMX spacecraft will launch from Tanegashima Space Center in Japan at 3:41 p.m. EDT on Monday, Oct. 19 2026 (4:41 a.m. JST on Tuesday, Oct. 20 2026). After arriving at Mars in August 2027, it will begin a detailed survey of the two moons. Sample collection from Phobos’ surface will not occur until December 2028, and the sample will be returned to Earth in 2031.

NASA’s contributions are multifaceted. The MEGANE spectrograph, developed by the Johns Hopkins Applied Physics Laboratory, will be mounted on one of the spacecraft’s landing legs. It will measure neutrons and gamma rays emitted from Phobos’ surface to determine its chemical composition and provide clues to its origin.

NASA also supplies the Pneumatic Sampler (P‑Sampler), a technology demonstration developed by Honeybee Robotics, a Blue Origin company. This system collects surface material using high‑pressure nitrogen bursts, complementing JAXA’s C‑Sampler, which extracts cores a few inches deeper.

In addition, NASA provides communications and navigation support from its Deep Space Network and funds U.S. scientists on the MMX science team. It will curate about 15 % of the returned sample at the Johnson Space Center Astromaterials Lab in Houston, making it available for research for decades.

NASA leaders have underscored the importance of this partnership. Nicky Fox, associate administrator of the Science Mission Directorate, said the NASA‑JAXA sample curation partnership is extremely valuable. Tom Statler, MMX program executive, added that understanding the origins of Phobos and Deimos will illuminate the history of the formation of the inner planets.

This mission, funded under NASA’s Discovery Program managed by the Marshall Space Flight Center, represents a major advance for planetary science and paves the way for future human exploration of Mars.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='en' AND body='NASA is playing a pivotal role in the Martian Moons eXploration (MMX) mission of the Japan Aerospace Exploration Agency (JAXA). The mission’s primary goal is to characterize Mars’ moons, Phobos and Deimos, determine their origins, and return a sample of Phobos to Earth.

The MMX spacecraft will launch from Tanegashima Space Center in Japan at 3:41 p.m. EDT on Monday, Oct. 19 2026 (4:41 a.m. JST on Tuesday, Oct. 20 2026). After arriving at Mars in August 2027, it will begin a detailed survey of the two moons. Sample collection from Phobos’ surface will not occur until December 2028, and the sample will be returned to Earth in 2031.

NASA’s contributions are multifaceted. The MEGANE spectrograph, developed by the Johns Hopkins Applied Physics Laboratory, will be mounted on one of the spacecraft’s landing legs. It will measure neutrons and gamma rays emitted from Phobos’ surface to determine its chemical composition and provide clues to its origin.

NASA also supplies the Pneumatic Sampler (P‑Sampler), a technology demonstration developed by Honeybee Robotics, a Blue Origin company. This system collects surface material using high‑pressure nitrogen bursts, complementing JAXA’s C‑Sampler, which extracts cores a few inches deeper.

In addition, NASA provides communications and navigation support from its Deep Space Network and funds U.S. scientists on the MMX science team. It will curate about 15 % of the returned sample at the Johnson Space Center Astromaterials Lab in Houston, making it available for research for decades.

NASA leaders have underscored the importance of this partnership. Nicky Fox, associate administrator of the Science Mission Directorate, said the NASA‑JAXA sample curation partnership is extremely valuable. Tom Statler, MMX program executive, added that understanding the origins of Phobos and Deimos will illuminate the early history of the inner planets.

This mission, funded under NASA’s Discovery Program managed by the Marshall Space Flight Center, represents a major advance for planetary science and paves the way for future human exploration of Mars.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-cb74cb8a-d458-48d4-add1-778ea07c63d1-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='es';
UPDATE content_translations_extra SET body='NASA está desempeñando un papel decisivo en la misión Martian Moons eXploration (MMX) de la Agencia Japonesa de Exploración Espacial (JAXA). El objetivo principal de la misión es caracterizar las lunas de Marte, Fobos y Deimos, determinar sus orígenes y devolver una muestra de Fobos a la Tierra.

La nave MMX se lanzará desde el Centro Espacial Tanegashima en Japón a las 3:41 p.m. EDT el lunes 19 de octubre de 2026 (4:41 a.m. JST el martes 20 de octubre de 2026). Tras llegar a Marte en agosto de 2027, comenzará un estudio detallado de las dos lunas. La recolección de una muestra de la superficie de Fobos no ocurrirá antes de diciembre de 2028, y la muestra se devolverá a la Tierra en 2031.

Las contribuciones de NASA son múltiples. El espectrografo MEGANE, desarrollado por el Laboratorio de Física Aplicada de la Universidad Johns Hopkins, se montará en una de las patas de aterrizaje de la nave. Medirá neutrones y rayos gamma emitidos por la superficie de Fobos para determinar su composición química y proporcionar pistas sobre su origen.

NASA también suministra el Pneumatic Sampler (P‑Sampler), una demostración tecnológica desarrollada por Honeybee Robotics, una empresa de Blue Origin. Este sistema recoge material superficial mediante ráfagas de nitrógeno de alta presión, complementando el C‑Sampler de JAXA, que extrae núcleos unas pulgadas más abajo.

Además, NASA proporciona soporte de comunicaciones y navegación desde su Red de Espacio Profundo y financia a científicos estadounidenses que forman parte del equipo científico de MMX. Conservará aproximadamente el 15 % de la muestra devuelta en el Laboratorio de Astromateriales del Centro Johnson en Houston, haciéndola disponible para la investigación durante décadas.

Los líderes de NASA han subrayado la importancia de esta colaboración. Nicky Fox, administradora adjunta de la Dirección de Misiones Científicas, dijo que la asociación de conservación de muestras entre NASA y JAXA es extremadamente valiosa. Tom Statler, ejecutivo del programa MMX, añadió que comprender los orígenes de Fobos y Deimos iluminará la historia de la formación de los planetas interiores.

Esta misión, financiada bajo el Programa Discovery de NASA gestionado por el Centro de Vuelo Espacial Marshall, representa un gran avance para la ciencia planetaria y allana el camino para futuras exploraciones humanas de Marte.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='es' AND body='NASA está desempeñando un papel decisivo en la misión Martian Moons eXploration (MMX) de la Agencia Japonesa de Exploración Espacial (JAXA). El objetivo principal de la misión es caracterizar las lunas de Marte, Fobos y Deimos, determinar sus orígenes y devolver una muestra de Fobos a la Tierra.

La nave MMX se lanzará desde el Centro Espacial Tanegashima en Japón a las 3:41 p.m. EDT el lunes 19 de octubre de 2026 (4:41 a.m. JST el martes 20 de octubre de 2026). Tras llegar a Marte en agosto de 2027, comenzará una encuesta detallada de las dos lunas. La recolección de una muestra de la superficie de Fobos no ocurrirá antes de diciembre de 2028, y la muestra se devolverá a la Tierra en 2031.

Las contribuciones de NASA son múltiples. El espectrografo MEGANE, desarrollado por el Laboratorio de Física Aplicada de la Universidad Johns Hopkins, se montará en una de las patas de aterrizaje de la nave. Medirá neutrones y rayos gamma emitidos por la superficie de Fobos para determinar su composición química y proporcionar pistas sobre su origen.

NASA también suministra el Pneumatic Sampler (P‑Sampler), una demostración tecnológica desarrollada por Honeybee Robotics, una empresa de Blue Origin. Este sistema recoge material superficial mediante ráfagas de nitrógeno de alta presión, complementando el C‑Sampler de JAXA, que extrae núcleos a pocos centímetros de profundidad.

Además, NASA proporciona soporte de comunicaciones y navegación desde su Red de Espacio Profundo y financia a científicos estadounidenses que forman parte del equipo científico de MMX. Curará aproximadamente el 15 % de la muestra devuelta en el Laboratorio de Astromateriales del Centro Johnson en Houston, haciéndola disponible para la investigación durante décadas.

Los líderes de NASA han subrayado la importancia de esta colaboración. Nicky Fox, administradora adjunta de la Dirección de Misiones Científicas, dijo que la asociación de conservación de muestras entre NASA y JAXA es extremadamente valiosa. Tom Statler, ejecutivo del programa MMX, añadió que comprender los orígenes de Fobos y Deimos iluminará la historia temprana de los planetas interiores.

Esta misión, financiada bajo el Programa Discovery de NASA gestionado por el Centro de Vuelo Espacial Marshall, representa un gran avance para la ciencia planetaria y allana el camino para futuras exploraciones humanas de Marte.';
UPDATE content_translations_extra SET summary='NASA aporta el espectrografo MEGANE y el P‑Sampler, ofrece soporte de la Deep Space Network y financia a científicos estadounidenses. La misión se lanza el 19 de octubre de 2026, llega a Marte en agosto de 2027, toma muestras en diciembre de 2028 y las entrega en 2031.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='es' AND summary='NASA aporta el espectrografo MEGANE y el P‑Sampler, ofrece soporte del Deep Space Network y financia a científicos estadounidenses. La misión se lanza el 19 de octubre de 2026, llega a Marte en agosto de 2027, toma muestras en diciembre de 2028 y las entrega en 2031.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-cb74cb8a-d458-48d4-add1-778ea07c63d1-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='pt';
UPDATE content_translations_extra SET body='NASA está desempenhando um papel decisivo na missão Martian Moons eXploration (MMX) da Agência Japonesa de Exploração Espacial (JAXA). O objetivo principal da missão é caracterizar as luas de Marte, Fobos e Deimos, determinar suas origens e devolver uma amostra de Fobos à Terra.

A nave MMX será lançada do Centro Espacial Tanegashima no Japão às 15:41 EDT na segunda‑feira, 19 de outubro de 2026 (4:41 a.m. JST na terça‑feira, 20 de outubro de 2026). Após chegar a Marte em agosto de 2027, iniciará um estudo detalhado das duas luas. A coleta de uma amostra da superfície de Fobos não ocorrerá antes de dezembro de 2028, e a amostra será devolvida à Terra em 2031.

As contribuições da NASA são múltiplas. O espectrografo MEGANE, desenvolvido pelo Laboratório de Física Aplicada da Johns Hopkins, será montado em uma das pernas de pouso da nave. Ele medirá nêutrons e raios gama emitidos pela superfície de Fobos para determinar sua composição química e fornecer pistas sobre sua origem.

A NASA também fornece o Pneumatic Sampler (P‑Sampler), uma demonstração tecnológica desenvolvida pela Honeybee Robotics, uma empresa da Blue Origin. Este sistema coleta material superficial usando rajadas de nitrogênio de alta pressão, complementando o C‑Sampler da JAXA, que extrai núcleos algumas polegadas mais abaixo.

Além disso, a NASA oferece suporte de comunicações e navegação por meio da sua Deep Space Network e financia cientistas americanos que fazem parte da equipe científica MMX. Ela conservará cerca de 15 % da amostra retornada no Laboratório de Astromateriais do Johnson Space Center em Houston, tornando-a disponível para pesquisa por décadas.

Os líderes da NASA destacaram a importância desta parceria. Nicky Fox, administradora adjunta da Direção de Missões Científicas, disse que a parceria de conservação de amostras entre a NASA e a JAXA é extremamente valiosa. Tom Statler, executivo do programa MMX, acrescentou que compreender as origens de Fobos e Deimos iluminará a história da formação dos planetas internos.

Esta missão, financiada sob o Programa Discovery da NASA gerenciado pelo Marshall Space Flight Center, representa um grande avanço para a ciência planetária e abre caminho para futuras explorações humanas de Marte.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='cb74cb8a-d458-48d4-add1-778ea07c63d1' AND locale='pt' AND body='NASA está desempenhando um papel decisivo na missão Martian Moons eXploration (MMX) da Agência Japonesa de Exploração Espacial (JAXA). O objetivo principal da missão é caracterizar as luas de Marte, Fobos e Deimos, determinar suas origens e devolver uma amostra de Fobos à Terra.

A nave MMX será lançada do Centro Espacial Tanegashima no Japão às 15:41 p.m. EDT na segunda‑feira, 19 de outubro de 2026 (4:41 a.m. JST na terça‑feira, 20 de outubro de 2026). Após chegar a Marte em agosto de 2027, iniciará uma pesquisa detalhada das duas luas. A coleta de uma amostra da superfície de Fobos não ocorrerá antes de dezembro de 2028, e a amostra será devolvida à Terra em 2031.

As contribuições da NASA são múltiplas. O espectrografo MEGANE, desenvolvido pelo Laboratório de Física Aplicada da Johns Hopkins, será montado em uma das pernas de pouso da nave. Ele medirá nêutrons e raios gama emitidos pela superfície de Fobos para determinar sua composição química e fornecer pistas sobre sua origem.

A NASA também fornece o Pneumatic Sampler (P‑Sampler), uma demonstração tecnológica desenvolvida pela Honeybee Robotics, uma empresa da Blue Origin. Este sistema coleta material superficial usando rajadas de nitrogênio de alta pressão, complementando o C‑Sampler da JAXA, que extrai núcleos alguns centímetros mais profundos.

Além disso, a NASA oferece suporte de comunicações e navegação da sua Deep Space Network e financia cientistas americanos que fazem parte da equipe científica MMX. Ela conservará cerca de 15 % da amostra retornada no Laboratório de Astromateriais do Johnson Space Center em Houston, tornando-a disponível para pesquisa por décadas.

Os líderes da NASA destacaram a importância desta parceria. Nicky Fox, administradora adjunta da Direção de Missões Científicas, disse que a parceria de conservação de amostras entre a NASA e a JAXA é extremamente valiosa. Tom Statler, executivo do programa MMX, acrescentou que compreender as origens de Fobos e Deimos iluminará a história inicial dos planetas internos.

Esta missão, financiada sob o Programa Discovery da NASA gerenciado pelo Marshall Space Flight Center, representa um grande avanço para a ciência planetária e abre caminho para futuras explorações humanas de Marte.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-mars-network-2026-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-mars-network-2026' AND locale='pt';
UPDATE content_translations_extra SET body='## Um retransmissor em órbita de Marte, não uma nave de pouso

A NASA anunciou em 1º de setembro de 2026 que havia selecionado a Blue Origin para desenvolver a Mars Telecommunications Network. O projeto envolve uma nave colocada em órbita ao redor de Marte para retransmitir dados, imagens, informações de navegação e comunicações críticas. Não se trata de uma nave de pouso nem de um componente do sistema de pouso lunar do programa Artemis.

## O que o contrato abrange

O contrato é de preço fixo e seu valor potencial máximo é de cerca de 700 milhões de dólares. Segundo a NASA, a Blue Origin deverá projetar, desenvolver, integrar, lançar e depois operar o orbitador. A entrega à agência é esperada até 31 de dezembro de 2028. Esse marco ainda não significa que as operações ao redor de Marte terão começado.

## Por que uma rede dedicada

As missões a Marte produzem imagens, dados científicos e informações de navegação que precisam ser retransmitidos à Terra. À medida que as missões robóticas se multiplicam, a capacidade e a flexibilidade da rede se tornam uma questão de infraestrutura. A NASA apresenta o projeto como um componente de sua arquitetura Space Communications and Navigation.

## Um cronograma ainda a cumprir

A NASA tem como meta a entrada em serviço ao redor de Marte em 2030. A Blue Origin descreve seu Mars Telecommunications Orbiter como um projeto de retransmissão de dados em alta velocidade. O sistema ainda precisa passar pelas fases de desenvolvimento, integração, lançamento e entrada em serviço. Essas datas são objetivos do programa, e o serviço ainda não está disponível.

## O que a iniciativa prepara

A iniciativa faz parte da estratégia Moon to Mars da NASA, que associa missões robóticas, comunicações e preparação para a exploração humana. Seu valor imediato está sobretudo em planejar uma capacidade dedicada de retransmissão antes que as necessidades de dados ultrapassem os meios existentes.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-mars-network-2026' AND locale='pt' AND body='## Um retransmissor em órbita de Marte, sem pouso

A NASA anunciou em 1º de setembro de 2026 que havia selecionado a Blue Origin para desenvolver a Mars Telecommunications Network. O projeto envolve uma nave colocada em órbita ao redor de Marte para retransmitir dados, imagens, informações de navegação e comunicações críticas. Não se trata de uma nave de pouso nem de um componente do sistema de pouso lunar do programa Artemis.

## O que o contrato abrange

O contrato é de preço fixo e seu valor potencial máximo é de cerca de 700 milhões de dólares. Segundo a NASA, a Blue Origin deverá projetar, desenvolver, integrar, lançar e depois operar o orbitador. A entrega à agência é esperada até 31 de dezembro de 2028. Esse marco ainda não significa que as operações ao redor de Marte terão começado.

## Por que uma rede dedicada

As missões a Marte produzem imagens, dados científicos e informações de navegação que precisam ser retransmitidos à Terra. À medida que as missões robóticas se multiplicam, a capacidade e a flexibilidade da rede se tornam uma questão de infraestrutura. A NASA apresenta o projeto como um componente de sua arquitetura Space Communications and Navigation.

## Um cronograma ainda a cumprir

A NASA tem como meta a entrada em serviço ao redor de Marte em 2030. A Blue Origin descreve seu Mars Telecommunications Orbiter como um projeto de retransmissão de dados em alta velocidade. O sistema ainda precisa passar pelas fases de desenvolvimento, integração, lançamento e entrada em serviço. Essas datas são objetivos do programa, e o serviço ainda não está disponível.

## O que a iniciativa prepara

A iniciativa faz parte da estratégia Moon to Mars da NASA, que associa missões robóticas, comunicações e preparação para a exploração humana. Seu valor imediato está sobretudo em planejar uma capacidade dedicada de retransmissão antes que as necessidades de dados ultrapassem os meios existentes.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-nasa-terran-r-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-nasa-terran-r' AND locale='en';
UPDATE content_translations SET body='## An entry into a contract, not a mission

NASA announced on September 9, 2026 the addition of Terran R, Relativity Space''s launcher, to the NASA Launch Services II contract. This decision makes the service eligible for future agency orders. However, it does not designate a specific payload, a NASA launch date, or the funding of a particular mission.

## How the NLS II system works

NLS II is a multi‑supplier, successive‑order contract. Its integration mechanism allows new providers to compete regularly, and allows already selected providers to add a vehicle. The ordering period runs until June 2030; the overall execution period extends until December 2032. The goal is to preserve several launch options rather than tie all missions to a single launcher.

## What NASA can buy next

The Launch Services Program can pair scientific, technological, or crewed flight missions with the services available under the contract. The agency can also provide this type of service to other U.S. public agencies. Terran R''s contractual status therefore opens a possibility for future competition: it does not certify a specific launch.

## A vehicle still awaited in flight

The NASA planning page mentions a first flight of Terran R scheduled in 2027 from Florida for satellites of the R5 program. This schedule remains a program objective. The fact that a launcher is added to NLS II does not replace its tests, flight demonstrations, or the assessment of a mission that could one day be entrusted to it.

## The important distinction for the reader

The announcement signals that NASA is expanding its portfolio of potential commercial launchers. It does not allow one to assert that Terran R already has a NASA mission assigned or that it has been flight-validated by the agency. This nuance is essential in a sector where framework contracts, demonstrations, and operational orders correspond to different stages.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-nasa-terran-r' AND locale='en' AND body='## An entry into a contract, not a mission

NASA announced on September 9, 2026 the addition of Terran R, Relativity Space''s launcher, to the NASA Launch Services II contract. This decision makes the service eligible for future agency orders. However, it does not designate a specific payload, a NASA launch date, or the funding of a particular mission.

## How the NLS II system works

NLS II is a multi‑supplier, successive‑order contract. Its integration mechanism allows new providers to compete regularly, and allows already selected providers to add a vehicle. The ordering period runs until June 2030; the overall execution period extends until December 2032. The goal is to preserve several launch options rather than tie all missions to a single launcher.

## What the NASA can buy next

The Launch Services Program can pair scientific, technological, or crewed flight missions with the services available under the contract. The agency can also provide this type of service to other U.S. public agencies. Terran R''s contractual status therefore opens a possibility for future competition: it does not certify a specific launch.

## A vehicle still awaited in flight

The NASA planning page mentions a first flight of Terran R scheduled in 2027 from Florida for satellites of the R5 program. This schedule remains a program objective. The fact that a launcher is added to NLS II does not replace its tests, flight demonstrations, or the mission assessment that could one day be entrusted to it.

## The important distinction for the reader

The announcement signals that NASA is expanding its portfolio of potential commercial launchers. It does not allow one to assert that Terran R already has a NASA mission assigned or that it has been flight-validated by the agency. This nuance is essential in a sector where framework contracts, demonstrations, and operational orders correspond to different stages.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-nasa-terran-r-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-nasa-terran-r' AND locale='es';
UPDATE content_translations_extra SET body='## La incorporación a un contrato, sin asignación de misión

La NASA anunció el 9 de septiembre de 2026 la incorporación de Terran R, el lanzador de Relativity Space, al contrato NASA Launch Services II. Esta decisión hace que el servicio sea elegible para futuros pedidos de la agencia. Sin embargo, no identifica ninguna carga útil concreta, ninguna fecha de lanzamiento de la NASA ni la financiación de una misión particular.

## Cómo funciona el sistema NLS II

NLS II es un contrato con múltiples proveedores y pedidos sucesivos. Su mecanismo de integración permite a nuevos proveedores competir regularmente y a los proveedores ya seleccionados añadir un vehículo. El período de pedidos se extiende hasta junio de 2030 y el período global de ejecución hasta diciembre de 2032. El objetivo es preservar varias opciones de lanzamiento en lugar de vincular todas las misiones a un único lanzador.

## Lo que la NASA puede contratar después

El Launch Services Program puede asociar misiones científicas, tecnológicas o de vuelo tripulado a los servicios disponibles en el contrato. La agencia también puede prestar este tipo de servicio a otros organismos públicos estadounidenses. La situación contractual de Terran R abre así la posibilidad de competir en el futuro, pero no equivale a certificar un lanzamiento concreto.

## Un vehículo cuyo vuelo aún se espera

La página de planificación de la NASA menciona un primer vuelo de Terran R previsto en 2027 desde Florida para satélites del programa R5. Este calendario sigue siendo un objetivo del programa. La incorporación de un lanzador a NLS II no sustituye sus pruebas, sus demostraciones de vuelo ni la evaluación de la misión que algún día podría confiársele.

## La distinción importante para el lector

El anuncio indica que la NASA amplía su cartera de posibles lanzadores comerciales. No permite afirmar que Terran R ya tenga asignada una misión de la NASA o que la agencia lo haya validado en vuelo. Este matiz es esencial en un sector donde los contratos marco, las demostraciones y los pedidos operativos corresponden a etapas distintas.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-nasa-terran-r' AND locale='es' AND body='La NASA anunció el 9 de septiembre de 2026 la incorporación del cohete Terran R de Relativity Space al contrato NASA Launch Services II.
Esta decisión hace que el servicio de lanzamiento sea elegible para futuras misiones encargadas por la agencia.
Se trata de una entrada en un contrato con múltiples proveedores, y no de la asignación de un lanzamiento determinado.
El comunicado no designa ninguna carga útil, ninguna fecha de vuelo para la NASA y ningún monto de pedido asociado al Terran R.
El mecanismo de integración del contrato NLS II permite cada año que nuevos proveedores se postulen y a las empresas ya seleccionadas añadir vehículos.
El período de pedido dura hasta junio de 2030 y el período global de ejecución hasta diciembre de 2032.
Estos contratos pueden servir a las direcciones de la NASA dedicadas al vuelo tripulado, a las ciencias y a las tecnologías.
La agencia también puede proporcionar servicios de lanzamiento a otras agencias públicas estadounidenses, incluida la NOAA.
La información importante es, por lo tanto, la ampliación de la futura elección de la NASA.
No debe interpretarse como una validación en vuelo del cohete ni como el anuncio de una misión ya financiada.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-2a051bef-6cf2-4b32-8615-4f96674b98d0-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='ar';
UPDATE content_translations SET body='يُطلق Google إعدادًا جديدًا لتاريخ خدمات البحث. وفقًا للشركة، سيسمح هذا بالإبقاء على تاريخ الخدمات مثل Google Search و Maps أو Shopping مع رفض استخدام الأنشطة المستقبلية المعنية لتدريب نماذجها التوليدية.

التغيير يتعلق باختيار التدريب، وليس بإزالة التاريخ تلقائيًا. لذلك يجب على المستخدمين التمييز بين حفظ أنشطتهم، وتفضيلات التخصيص، والاستخدام المستقبلي المحتمل للتدريب.

تشير Google إلى أن النشر سيكون تدريجيًا. طالما أن الإعداد الجديد لا يظهر في حساب، يمكن أن تبقى الضوابط الحالية قابلة للتطبيق. كما توضح صفحة المساعدة في Google أن النطاق يتعلق بالأنشطة المستقبلية التي تنتمي إلى هذا الإعداد.

بالنسبة للمستخدمين، الفائدة هي أن يتمكنوا من فصل قررتين كانتا أكثر ارتباطًا: الاحتفاظ بسجل مفيد لبعض الخدمات ورفض، عندما يتوفر الخيار، استخدامه لتحسين النماذج التوليدية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='ar' AND body='يُطلق Google إعدادًا جديدًا لتاريخ خدمات البحث. وفقًا للشركة، سيسمح هذا بالإبقاء على تاريخ الخدمات مثل Google Search و Maps أو Shopping مع رفض استخدام الأنشطة المستقبلية المعنية لتدريب نماذجها التوليدية.

التغيير يتعلق باختيار التدريب، وليس بإزالة التاريخ تلقائيًا. لذلك يجب على المستخدمين التمييز بين حفظ أنشطتهم، وتفضيلات التخصيص، والاستخدام المستقبلي المحتمل للتدريب.

تشير Google إلى أن النشر سيكون تدريجيًا. طالما أن الإعداد الجديد لا يظهر في حساب، يمكن أن تبقى الضوابط الحالية قابلة للتطبيق. كما يوضح صفحة المساعدة في Google أن النطاق يتعلق بالأنشطة المستقبلية التي تنتمي إلى هذا الإعداد.

بالنسبة للمستخدمين، الفائدة هي أن يتمكنوا من فصل قررتين كانتا أكثر ارتباطًا: الاحتفاظ بسجل مفيد لبعض الخدمات ورفض، عندما يتوفر الخيار، استخدامه لتحسين النماذج التوليدية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-2a051bef-6cf2-4b32-8615-4f96674b98d0-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='en';
UPDATE content_translations SET body='Google deploys a new setting for Search Services History. According to the company, it will allow keeping the history of services such as Google Search, Maps or Shopping while opting out of the use of related future activities to train its generative models.

The change concerns the choice of training, not an automatic deletion of history. Users therefore need to distinguish the retention of their activities, personalization preferences, and potential future use for training.

Google indicates that the deployment will be gradual. As long as the new setting does not appear in an account, existing controls may remain applicable. Google''s help page also specifies that the scope concerns future activities falling under this parameter.

For users, the benefit is being able to separate two decisions that were more closely linked: keeping a history useful to certain services and refusing, when the option is available, its use for improving generative models.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='en' AND body='Google deploys a new setting for Search Services History. According to the company, it will allow keeping the history of services such as Google Search, Maps or Shopping while refusing that future related activities be used to train its generative models.

The change concerns the choice of training, not an automatic deletion of history. Users therefore need to distinguish the retention of their activities, personalization preferences, and potential future use for training.

Google indicates that the deployment will be gradual. As long as the new setting does not appear in an account, existing controls may remain applicable. Google''s help page also specifies that the scope concerns future activities falling under this parameter.

For users, the benefit is being able to separate two decisions that were more closely linked: keeping a history useful to certain services and refusing, when the option is available, its use for improving generative models.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-2a051bef-6cf2-4b32-8615-4f96674b98d0-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='es';
UPDATE content_translations_extra SET excerpt='Google anuncia un ajuste que permite conservar el historial de ciertos servicios de búsqueda y rechazar el uso de las actividades futuras para entrenar modelos generativos.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='es' AND excerpt='Google anuncia un ajuste que permite conservar el historial de ciertos servicios de búsqueda mientras rechaza el uso de las actividades futuras para entrenar modelos generativos.';
UPDATE content_translations_extra SET body='Google despliega un nuevo ajuste para Search Services History. Según la empresa, permitirá conservar el historial de servicios como Google Search, Maps o Shopping a la vez que permite rechazar el uso de las actividades futuras relacionadas para entrenar sus modelos generativos.

El cambio se refiere a la elección de entrenamiento, no a la supresión automática del historial. Los usuarios deben, por lo tanto, distinguir la conservación de sus actividades, las preferencias de personalización y el posible uso futuro para el entrenamiento.

Google indica que el despliegue será progresivo. Mientras el nuevo ajuste no aparezca en una cuenta, los controles existentes pueden seguir siendo aplicables. La página de ayuda de Google también indica que el alcance se refiere a las actividades futuras que estén bajo este parámetro.

Para los usuarios, el interés es poder separar dos decisiones que estaban más estrechamente vinculadas: conservar un historial útil para ciertos servicios y rechazar, cuando la opción esté disponible, su uso para la mejora de modelos generativos.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='es' AND body='Google despliega un nuevo ajuste para Search Services History. Según la empresa, permitirá conservar el historial de servicios como Google Search, Maps o Shopping mientras rechaza que las actividades futuras relacionadas se utilicen para entrenar sus modelos generativos.

El cambio se refiere a la elección de entrenamiento, no a la supresión automática del historial. Los usuarios deben, por lo tanto, distinguir la conservación de sus actividades, las preferencias de personalización y el posible uso futuro para el entrenamiento.

Google indica que el despliegue será progresivo. Mientras el nuevo ajuste no aparezca en una cuenta, los controles existentes pueden seguir siendo aplicables. La página de ayuda de Google también indica que el alcance se refiere a las actividades futuras que estén bajo este parámetro.

Para los usuarios, el interés es poder separar dos decisiones que estaban más estrechamente vinculadas: conservar un historial útil para ciertos servicios y rechazar, cuando la opción esté disponible, su uso para la mejora de modelos generativos.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-2a051bef-6cf2-4b32-8615-4f96674b98d0-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='pt';
UPDATE content_translations_extra SET body='Google lança um novo ajuste para o Histórico de Serviços de Busca. De acordo com a empresa, ele permitirá manter o histórico de serviços como Google Search, Maps ou Shopping, enquanto permite recusar o uso das atividades futuras relacionadas para treinar seus modelos generativos.

A mudança diz respeito à escolha de treinamento, não à exclusão automática do histórico. Os usuários, portanto, devem distinguir a conservação de suas atividades, as preferências de personalização e o uso futuro eventual para o treinamento.

O Google indica que a implantação será progressiva. Enquanto o novo ajuste não aparecer em uma conta, os controles existentes podem permanecer aplicáveis. A página de ajuda do Google também esclarece que o escopo se refere às atividades futuras que se enquadram neste parâmetro.

Para os usuários, o interesse é poder dissociar duas decisões que estavam mais estreitamente ligadas: manter um histórico útil a alguns serviços e recusar, quando a opção estiver disponível, seu uso para a melhoria de modelos generativos.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='2a051bef-6cf2-4b32-8615-4f96674b98d0' AND locale='pt' AND body='Google lança um novo ajuste para o Histórico de Serviços de Busca. De acordo com a empresa, ele permitirá manter o histórico de serviços como Google Search, Maps ou Shopping, enquanto impede que as atividades futuras relacionadas sejam usadas para treinar seus modelos generativos.

A mudança diz respeito à escolha de treinamento, não à exclusão automática do histórico. Os usuários, portanto, devem distinguir a conservação de suas atividades, as preferências de personalização e o uso futuro eventual para o treinamento.

O Google indica que a implantação será progressiva. Enquanto o novo ajuste não aparecer em uma conta, os controles existentes podem permanecer aplicáveis. A página de ajuda do Google também esclarece que o escopo se refere às atividades futuras que se enquadram neste parâmetro.

Para os usuários, o interesse é poder dissociar duas decisões que estavam mais estreitamente ligadas: manter um histórico útil a alguns serviços e recusar, quando a opção estiver disponível, seu uso para a melhoria de modelos generativos.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-21540f7c-f3d4-45b2-a6f6-879f1746735e-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='21540f7c-f3d4-45b2-a6f6-879f1746735e' AND locale='ar';
UPDATE content_translations SET excerpt='باحثو معهد ماساتشوستس للتكنولوجيا يطورون نظام مساعدة بالذكاء الاصطناعي لتحسين تصميم الهياكل',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='21540f7c-f3d4-45b2-a6f6-879f1746735e' AND locale='ar' AND excerpt='باحثو معهد ماساتشوستس للتكنولوجيا يطورون نظام مساعد بالذكاء الاصطناعي لتحسين تصميم الهياكل';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-f9dc5abc-c584-4383-8537-f61422a6e7f2-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='f9dc5abc-c584-4383-8537-f61422a6e7f2' AND locale='ar';
UPDATE content_translations SET excerpt='خطط لرحلات عطلاتك، احصل على نصائح الطريق، ابحث عن مواعيد محلية، وابحث عن قوائمك المحفوظة باستخدام الميزات الجديدة لخدمة Ask Maps.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='f9dc5abc-c584-4383-8537-f61422a6e7f2' AND locale='ar' AND excerpt='خطط لرحلاتك العطلات، احصل على نصائح الطريق، ابحث عن مواعيد محلية، وابحث عن قوائمك المحفوظة باستخدام الميزات الجديدة لخدمة Ask Maps.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-060d9a82-db42-4805-885c-058d2461ed54-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='060d9a82-db42-4805-885c-058d2461ed54' AND locale='ar';
UPDATE content_translations SET excerpt='سجّل مسبار باركر التابع لوكالة ناسا أصوات الرياح الشمسية، ما يقدّم منظورًا جديدًا لهذه الظاهرة الكونية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='060d9a82-db42-4805-885c-058d2461ed54' AND locale='ar' AND excerpt='سجّلت مسبار باركر التابعة لوكالة ناسا أصوات الرياح الشمسية، ما يقدّم منظورًا جديدًا لهذه الظاهرة الكونية.';
UPDATE content_translations SET body='سجّل مسبار باركر التابع لوكالة ناسا أصوات الرياح الشمسية، مما يقدّم منظورًا جديدًا لهذا الظاهرة الكونية. تم تحويل بيانات المسبار إلى أصوات، كاشفةً اهتزازات البلازما، وأمواج من نوع ''وِسلتر''، وأمواج تشتتية. هذا الاكتشاف يساهم في فهمنا للرياح الشمسية وسلوكها قرب الكواكب المختلفة. الرياح الشمسية هي تدفق من الجسيمات السريعة التي تهرب من الشمس، وعلى الرغم من أن الفضاء ينقل الأصوات بشكل ضعيف، فإن بيانات مسبار باركر توفر منظورًا جديدًا لهذا الظاهرة.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='060d9a82-db42-4805-885c-058d2461ed54' AND locale='ar' AND body='سجّلت مسبار باركر التابعة لوكالة ناسا أصوات الرياح الشمسية، مما يقدّم منظورًا جديدًا لهذا الظاهرة الكونية. تم تحويل بيانات المسبار إلى أصوات، كاشفةً اهتزازات البلازما، وأمواج من نوع ''وِسلتر''، وأمواج انتشارية. هذا الاكتشاف يساهم في فهمنا للرياح الشمسية وسلوكها قرب الكواكب المختلفة. الرياح الشمسية هي تدفق من الجسيمات السريعة التي تهرب من الشمس، وعلى الرغم من أن الفضاء ينقل الأصوات بشكل ضعيف، فإن بيانات مسبار باركر توفر منظورًا جديدًا لهذا الظاهرة.';
UPDATE content_translations SET summary='سجّل مسبار باركر التابع لناسا أصوات الرياح الشمسية، مما يوفر منظورًا جديدًا على هذه الظاهرة الكونية. تُرجمت بيانات المسبار إلى أصوات، مما كشف عن تذبذبات البلازما وموجات الويستلر وموجات تشتتية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='060d9a82-db42-4805-885c-058d2461ed54' AND locale='ar' AND summary='سجلت مسبار باركر التابع لناسا أصوات الرياح الشمسية، مما يوفر منظورا جديدا على هذا الظاهرة الكونية. تم ترجمة بيانات المسبار إلى صوت، مما كشف عن تذبذبات البلازما وموجات الويستلر وموجات الصوت المنبعثة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-6a2b22f2-5e9e-4742-b6c6-15764d82b1e6-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='ar';
UPDATE content_translations SET summary='يتيح توسع Google Playground للمستخدمين إنشاء الألعاب ومشاركتها دون كتابة أي تعليمات برمجية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='ar' AND summary='أصبح Google Playground متاحاً في أكثر من 30 دولة جديدة ويدعم أكثر من 40 لغة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-6a2b22f2-5e9e-4742-b6c6-15764d82b1e6-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='en';
UPDATE content_translations SET summary='The expansion of Google Playground allows users to create and share games without writing code.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='en' AND summary='Google Playground is now available in more than 30 new countries and supports over 40 languages.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-6a2b22f2-5e9e-4742-b6c6-15764d82b1e6-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='es';
UPDATE content_translations_extra SET summary='La expansión de Google Playground permite a los usuarios crear y compartir juegos sin escribir código.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='es' AND summary='Google Playground ya está disponible en más de 30 países nuevos y admite más de 40 idiomas.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-6a2b22f2-5e9e-4742-b6c6-15764d82b1e6-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='pt';
UPDATE content_translations_extra SET summary='A expansão do Google Playground permite aos usuários criar e compartilhar jogos sem escrever código.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='6a2b22f2-5e9e-4742-b6c6-15764d82b1e6' AND locale='pt' AND summary='O Google Playground já está disponível em mais de 30 novos países e oferece suporte a mais de 40 idiomas.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32' AND locale='ar';
UPDATE content_translations SET body='يُعَدّ البحث المباشر من جوجل مفيدًا لطرح الأسئلة والمناقشة بصوت عالٍ، لكن أحيانًا يكون من المفيد رؤية معلومات بصرية. بفضل النموذج الجديد Gemini 4 Live، يعرض البحث المباشر من جوجل الآن إجابات بصرية قابلة للتمحيص على الشاشة لإكمال المحادثة الصوتية. يمكن للمستخدمين النقر على أيقونة Live في تطبيق جوجل، وتفعيل الفيديو وطرح سؤالهم. أثناء المحادثة، تظهر التفاصيل الرئيسية في الوقت الفعلي على الشاشة، بالإضافة إلى روابط ويب للتعمق. النصوص والمرئيات على الشاشة مصممة بما يتناسب مع السؤال، مما يتيح للمستخدمين الرجوع بسرعة إلى عناصر مثل التعليمات خطوة بخطوة، المقارنات أو قائمة المتاجر المحلية، كل ذلك دون مقاطعة المحادثة.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32' AND locale='ar' AND body='يُعَدّ البحث المباشر من جوجل مفيدًا لطرح الأسئلة والمناقشة بصوت عالٍ، لكن أحيانًا يكون من المفيد رؤية معلومات بصرية. بفضل النموذج الجديد Gemini 4 Live، يعرض البحث المباشر من جوجل الآن إجابات بصرية قابلة للتمحيص على الشاشة لإكمال المحادثة الصوتية. يمكن للمستخدمين النقر على أيقونة Live في تطبيق جوجل، تفعيل الفيديو وطرح سؤاله. أثناء المحادثة، تظهر التفاصيل الرئيسية في الوقت الحقيقي على الشاشة، بالإضافة إلى روابط ويب للتعمق. النصوص والمرئيات على الشاشة مُتكيفة مع السؤال، مما يتيح للمستخدمين الإشارة بسرعة إلى عناصر مثل التعليمات خطوة بخطوة، المقارنات أو قائمة المتاجر المحلية، كل ذلك دون مقاطعة المحادثة.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32' AND locale='es';
UPDATE content_translations_extra SET body='La búsqueda en vivo de Google es útil para hacer preguntas y conversar en voz alta, pero a veces es útil ver información visual. Gracias al nuevo modelo Gemini 4 Live, la búsqueda en vivo de Google ahora muestra respuestas visuales fáciles de consultar de un vistazo en la pantalla para complementar la conversación vocal. Los usuarios pueden tocar el icono Live en la aplicación de Google, activar el video y hacer su pregunta. Durante la conversación, los detalles clave aparecen en tiempo real en la pantalla, así como enlaces web para profundizar. Los textos y los visuales en pantalla se adaptan a la pregunta, permitiendo a los usuarios consultar rápidamente elementos como instrucciones paso a paso, comparaciones o una lista de tiendas locales, todo sin interrumpir la conversación.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32' AND locale='es' AND body='La búsqueda en vivo de Google es útil para hacer preguntas y conversar en voz alta, pero a veces es útil ver información visual. Gracias al nuevo modelo Gemini 4 Live, la búsqueda en vivo de Google ahora muestra respuestas visuales de vistazo en la pantalla para complementar la conversación vocal. Los usuarios pueden tocar el icono Live en la aplicación de Google, activar el video y hacer su pregunta. Durante la conversación, los detalles clave aparecen en tiempo real en la pantalla, así como enlaces web para profundizar. Los textos y los visuales en pantalla se adaptan a la pregunta, permitiendo a los usuarios referenciar rápidamente elementos como instrucciones paso a paso, comparaciones o una lista de tiendas locales, todo sin interrumpir la conversación.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32' AND locale='pt';
UPDATE content_translations_extra SET body='A pesquisa ao vivo do Google é útil para fazer perguntas e conversar em voz alta, mas às vezes é útil ver informações visuais. Graças ao novo modelo Gemini 4 Live, a pesquisa ao vivo do Google agora exibe respostas visuais fáceis de consultar de relance na tela para complementar a conversa vocal. Os usuários podem tocar no ícone Live no aplicativo Google, ativar o vídeo e fazer sua pergunta. Durante a conversa, os detalhes-chave aparecem em tempo real na tela, bem como links da web para saber mais. Os textos e os visuais na tela são adaptados à pergunta, permitindo que os usuários façam referência rapidamente a elementos como instruções passo a passo, comparações ou uma lista de lojas locais, tudo sem interromper a conversa.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='85eb1b2d-f87e-409f-a0b2-06f5ebfaeb32' AND locale='pt' AND body='A pesquisa ao vivo do Google é útil para fazer perguntas e conversar em voz alta, mas às vezes é útil ver informações visuais. Graças ao novo modelo Gemini 4 Live, a pesquisa ao vivo do Google agora exibe respostas visuais rápidas na tela para complementar a conversa vocal. Os usuários podem tocar no ícone Live no aplicativo Google, ativar o vídeo e fazer sua pergunta. Durante a conversa, os detalhes-chave aparecem em tempo real na tela, bem como links da web para aprofundar. Os textos e os visuais na tela são adaptados à pergunta, permitindo que os usuários façam referência rapidamente a elementos como instruções passo a passo, comparações ou uma lista de lojas locais, tudo sem interromper a conversa.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-86a413fc-b658-439b-9e33-2b9363fef792-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='ar';
UPDATE content_translations SET body='نادي MIT Combat Robotics Club هو فريق طلابي مخصص لتصميم روبوتات القتال والمشاركة بها في المسابقات. وخلف الطابع الاستعراضي لهذه المنافسات، تكمن الأهمية التكنولوجية للنادي في دورة العمل التي يتبعها وهي تصور بنية للنظام، وتصنيع الأجزاء، وقياس حالات الإخفاق، ثم تحسين النظام.

وفقًا لـ MIT News والنادي، يعمل الطلاب على مجالات تشمل التصميم بمساعدة الحاسوب، والتحليل الإنشائي، والتشغيل بالقطع، واللحام، والإلكترونيات، وأنظمة الدفع. وتُستخدم المسابقات للاختبار في ظروف فعلية، إذ يقدم تعطل أحد الأجزاء أو انكساره ملاحظات مباشرة بشأن خيارات المواد ونقل الحركة والحماية.

لا يجعل هذا النهج روبوتات القتال نموذجًا لجميع الروبوتات. لكنه يوضح لماذا تتطلب مشاريع الأجهزة دورات اختبار قصيرة وموثقة. ويتيح بناء روبوتات صغيرة للأعضاء الجدد المشاركة قبل الانضمام إلى الفرق الفرعية التي تعمل على آلات أكثر تعقيدًا.

لذا، فإن جوهر الموضوع هو التعلم من خلال بناء النماذج الأولية أكثر مما هو الاستعراض، وهو نهج يتساوى فيه الاعتماد على النظام والسلامة والقدرة على إصلاحه مع الأداء من حيث الأهمية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='ar' AND body='فريق MIT Combat Robotics Club هو فريق طلابي مخصص لتصميم روبوتات القتال والمشاركة بها في المسابقات. وخلف الطابع الاستعراضي لهذه المنافسات، تكمن الأهمية التكنولوجية للنادي في دورة العمل التي يتبعها وهي تصور بنية للنظام، وتصنيع الأجزاء، وقياس حالات الإخفاق، ثم تحسين النظام.

وفقًا لـ MIT News والنادي، يعمل الطلاب على مجالات تشمل التصميم بمساعدة الحاسوب، والتحليل الإنشائي، والتشغيل بالقطع، واللحام، والإلكترونيات، وأنظمة الدفع. وتُستخدم المسابقات للاختبار في ظروف فعلية، إذ يقدم تعطل أحد الأجزاء أو انكساره ملاحظات مباشرة بشأن خيارات المواد ونقل الحركة والحماية.

لا يجعل هذا النهج روبوتات القتال نموذجًا لجميع الروبوتات. لكنه يوضح لماذا تتطلب مشاريع الأجهزة دورات اختبار قصيرة وموثقة. ويتيح بناء روبوتات صغيرة للأعضاء الجدد المشاركة قبل الانضمام إلى الفرق الفرعية التي تعمل على آلات أكثر تعقيدًا.

لذا، فإن جوهر الموضوع هو التعلم من خلال بناء النماذج الأولية أكثر مما هو الاستعراض، وهو نهج يتساوى فيه الاعتماد على النظام والسلامة والقدرة على إصلاحه مع الأداء من حيث الأهمية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-86a413fc-b658-439b-9e33-2b9363fef792-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='es';
UPDATE content_translations_extra SET body='El MIT Combat Robotics Club es un equipo estudiantil dedicado al diseño de robots de combate y a participar en competiciones con ellos. Tras el carácter espectacular de estas pruebas, el interés tecnológico del club radica en su ciclo de trabajo: concebir una arquitectura, fabricar piezas, medir los fallos y después mejorar el sistema.

Según MIT News y el club, los estudiantes trabajan, entre otros ámbitos, en diseño asistido por ordenador, análisis de estructuras, mecanizado, soldadura, electrónica y sistemas de accionamiento. Las competiciones sirven como pruebas en condiciones reales: una avería o una rotura proporciona información directa sobre las decisiones relativas a los materiales, la transmisión y la protección.

Este enfoque no convierte la robótica de combate en un modelo para todos los robots. Sin embargo, muestra por qué los proyectos de hardware requieren ciclos de prueba breves y documentados. Para los nuevos miembros, construir robots pequeños permite participar antes de incorporarse a los subequipos que trabajan en máquinas más complejas.

El tema tiene, por tanto, menos que ver con el espectáculo que con el aprendizaje mediante la creación de prototipos: una disciplina en la que la fiabilidad, la seguridad y la capacidad de reparación importan tanto como el rendimiento.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='es' AND body='El MIT Combat Robotics Club es un equipo estudiantil dedicado al diseño de robots de combate y a su participación en competiciones. Tras el carácter espectacular de estas pruebas, el interés tecnológico del club radica en su ciclo de trabajo: concebir una arquitectura, fabricar piezas, medir los fallos y después mejorar el sistema.

Según MIT News y el club, los estudiantes trabajan, entre otros ámbitos, en diseño asistido por ordenador, análisis de estructuras, mecanizado, soldadura, electrónica y sistemas de accionamiento. Las competiciones sirven como pruebas en condiciones reales: una avería o una rotura proporciona información directa sobre las decisiones relativas a los materiales, la transmisión y la protección.

Este enfoque no convierte la robótica de combate en un modelo para todos los robots. Sin embargo, muestra por qué los proyectos de hardware requieren ciclos de prueba breves y documentados. Para los nuevos miembros, construir robots pequeños permite participar antes de incorporarse a los subequipos que trabajan en máquinas más complejas.

El tema tiene, por tanto, menos que ver con el espectáculo que con el aprendizaje mediante la creación de prototipos: una disciplina en la que la fiabilidad, la seguridad y la capacidad de reparación importan tanto como el rendimiento.';
UPDATE content_translations_extra SET summary='El club de robótica de combate del MIT ilustra una formación práctica en la que el diseño, la fabricación, las pruebas y la mejora se suceden en robots reales.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='es' AND summary='El club de robótica de combate del MIT ilustra una formación práctica en la que el diseño, la fabricación, las pruebas y la mejora se suceden sobre robots reales.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-86a413fc-b658-439b-9e33-2b9363fef792-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='pt';
UPDATE content_translations_extra SET title='Robótica de combate no MIT: aprender a projetar testando máquinas',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='pt' AND title='Robótica de combate no MIT: aprender a concepção por meio de máquinas testadas';
UPDATE content_translations_extra SET excerpt='O MIT Combat Robotics Club usa competições de robôs para treinar seus membros em design, eletrônica, fabricação e aperfeiçoamento técnico iterativo.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='pt' AND excerpt='O MIT Combat Robotics Club usa competições de robôs para treinar seus membros em design, eletrônica, fabricação e iteração técnica.';
UPDATE content_translations_extra SET body='O MIT Combat Robotics Club é uma equipe estudantil dedicada ao projeto de robôs de combate e à participação em competições com eles.
Por trás do caráter espetacular, o interesse tecnológico do clube reside no ciclo de trabalho: imaginar uma arquitetura, fabricar peças, medir falhas e então melhorar o sistema.

Segundo o MIT News e o clube, os estudantes trabalham, entre outras áreas, com design assistido por computador, análise de estruturas, usinagem, soldagem, eletrônica e sistemas de treinamento.
As competições servem como teste em condições reais: uma falha ou ruptura fornece um retorno direto sobre as escolhas de materiais, transmissão e proteção.

Essa abordagem não transforma a robótica de combate em modelo para todos os robôs. Ela mostra, no entanto, por que os projetos de hardware exigem ciclos de teste curtos e documentados. Para os novos membros, a construção de pequenos robôs permite participar antes de se juntar às sub-equipes que trabalham em máquinas mais complexas.

O assunto, portanto, diz respeito menos ao espetáculo do que ao aprendizado por prototipagem: uma disciplina em que a confiabilidade, a segurança e a capacidade de reparar contam tanto quanto o desempenho.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='86a413fc-b658-439b-9e33-2b9363fef792' AND locale='pt' AND body='O MIT Combat Robotics Club é uma equipe estudantil dedicada ao design e à competição de robôs de combate.
Por trás da fórmula espetacular, seu interesse tecnológico reside no ciclo de trabalho: imaginar uma arquitetura, fabricar peças, medir falhas, e então melhorar o sistema.
Segundo o MIT News e o clube, os estudantes trabalham principalmente com design assistido por computador, análise de estruturas, usinagem, soldagem, eletrônica e sistemas de treinamento.
As competições servem como teste em condições reais: uma falha ou ruptura fornece um retorno direto sobre as escolhas de materiais, transmissão e proteção.
Essa abordagem não transforma a robótica de combate em modelo para todos os robôs.
Ela mostra, no entanto, por que os projetos de hardware exigem ciclos de teste curtos e documentados.
Para os novos membros, a construção de pequenos robôs permite participar antes de se juntar às sub-equipes que trabalham em máquinas mais complexas.
O assunto, portanto, é menos um espetáculo do que aprendizado por prototipagem: uma disciplina onde a confiabilidade, a segurança e a capacidade de reparar contam tanto quanto o desempenho.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ram-starlink-wifi-2026-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-ram-starlink-wifi-2026' AND locale='ar';
UPDATE content_translations SET excerpt='أفادت عدة وسائل إعلامية بوجود اتفاق وخطة لنشر الخدمة في عام 2027. تقارير أخرى تشير إلى أنه لم يتم اختيار أي مزود بعد بشكل نهائي. لذلك لا يمكن تقديم الخدمة على أنها متاحة بالفعل.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ram-starlink-wifi-2026' AND locale='ar' AND excerpt='أفاد عدة وسائل إعلامية باتفاق وتوزيع مستهدف في عام 2027. تقارير أخرى تشير إلى أنه لم يتم اختيار أي مزود بعد بشكل نهائي. لذلك لا يمكن تقديم الخدمة على أنها متاحة بالفعل.';
UPDATE content_translations SET body='الحكم: تفيد عدة وسائل إعلام بوجود مشروع لتوفير الواي فاي على متن الطائرات بحلول عام 2027، لكن المعلومات العامة المتاحة لا تسمح بالتأكيد على أن ركاب رويال إير المغرب يتمتعون بالفعل بخدمة ستارلينك. كما تتناقض هذه المعلومات بشأن ما إذا كان الاتفاق نهائيًا.

في 18 أغسطس 2026، أعلنت Africa Intelligence أن هناك اتفاقاً قد تم التوصل إليه بين Royal Air Maroc و Starlink بعد عدة أشهر من المفاوضات. وفقاً لهذه الوسيلة الإعلامية، كان من المفترض أن يجهز حل SpaceX كامل أسطول الشركة المغربية بحلول عام 2027.

في اليوم التالي، كتب Médias24 أن مصدرًا مخولًا داخل Royal Air Maroc أكد له تشغيلًا اعتبارًا من عام 2027. تذكّر الوسيلة الإعلامية بأن نشر الخدمة بهذه الطريقة يتطلب تركيب معدات ملائمة لكل نوع من الطائرات واعتمادها. ويجعل هذا القيد من الضروري وضع جدول زمني لكل طائرة على حدة.

تم نشر معلومة متضاربة على أي حال من قبل الصحيفة (Assahifa) في 18 أغسطس. تقول الوسيلة الإعلامية إنها سألت مصادر رسمية في الشركة، أفادت بأن Royal Air Maroc كانت لا تزال تتفاوض مع عدة مورّدين ولم تحسم اختيارها النهائي. ومع ذلك، أكدت هذه المصادر نفسها الهدف من إطلاق اتصال بالإنترنت أثناء الرحلة في عام 2027.

Starlink Aviation يعتمد على مجموعة من الأقمار الصناعية في المدار الأرضي المنخفض وعلى معدات مثبتة على متن الطائرة. عمليًا، سيعتمد توفر الخدمة للمسافر على الطائرة المجهزة فعليًا، وعلى الاعتمادات والتغطية وقواعد الاستخدام والعرض التجاري الذي تختاره الشركة.

في 25 سبتمبر 2026، لم يحدد TAMUSNI أي بيان عام من Royal Air Maroc أو Starlink يحدد تاريخ الإطلاق، الأجهزة المعنية، الخطوط التي تُخدم، السعر أو شروط الوصول. عدم وجود منشور رسمي لا يثبت عدم وجود أي عقد، لكنه يمنع اعتبار الشروط كموثقة علنًا.

الخلاصة العملية: لا يجب على المسافرين أن يفترضوا أن رحلة Royal Air Maroc تقدم بالفعل خدمة Wi‑Fi Starlink. يجب الانتظار لإعلان رسمي، ومن الأفضل أن تكون هناك إشارة أثناء الحجز توضح ما إذا كانت الطائرة المخصصة للرحلة مجهزة بالخدمة. ستقوم TAMUSNI بتحديث هذا التحقق فور توفر تواصل مباشر من الشركة أو من Starlink.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ram-starlink-wifi-2026' AND locale='ar' AND body='الحكم: يُبلغ عن مشروع واي فاي على متن يهدف إلى عام 2027 من قبل عدة وسائل إعلام، لكن المعلومات العامة المتاحة لا تسمح بالتأكيد على أن ركاب طيران رويال أير المغرب لديهم بالفعل ستارلينك. كما تتعارض أيضًا فيما يتعلق بطبيعة الاتفاقية النهائية.

في 18 أغسطس 2026، أعلنت Africa Intelligence أن هناك اتفاقاً قد تم التوصل إليه بين Royal Air Maroc و Starlink بعد عدة أشهر من المفاوضات. وفقاً لهذا الوسيط، كان من المفترض أن يجهز حل SpaceX جميع أسطول الشركة المغربية بحلول عام 2027.

في اليوم التالي، كتب Médias24 أن مصدرًا مخولًا داخل Royal Air Maroc أكد له تشغيلًا اعتبارًا من عام 2027. يذكر الإعلام أن مثل هذا النشر يتطلب تثبيت واعتماد معدات ملائمة لكل نوع من الطائرات. تجعل هذه القيود ضرورة وجود جدول زمني لكل جهاز على حدة.

تم نشر معلومة متضاربة على أي حال من قبل الصحيفة (Assahifa) في 18 أغسطس. تقول الوسيلة الإعلامية بأنها استجوبت مصادر رسمية من الشركة، وفقًا لما تقول إن Royal Air Maroc ما زالت تتفاوض مع عدة مورّدين ولم تقرّر اختياره النهائي. ومع ذلك، أكدت هذه المصادر نفسها الهدف من إطلاق اتصال بالإنترنت أثناء الرحلة في عام 2027.

Starlink Aviation يعتمد على مجموعة من الأقمار الصناعية في المدار الأرضي المنخفض وعلى معدات مثبتة على متن الطائرة. في الممارسة العملية، ستعتمد توفر الخدمة للمسافر على الطائرة التي تم تجهيزها فعليًا، على الشهادات، على التغطية، على قواعد الاستخدام، وعلى العرض التجاري الذي تختاره الشركة.

في 25 سبتمبر 2026، لم يحدد TAMUSNI أي بيان عام من Royal Air Maroc أو Starlink يحدد تاريخ الإطلاق، الأجهزة المعنية، الخطوط التي تُخدم، السعر أو شروط الوصول. عدم وجود منشور رسمي لا يثبت عدم وجود أي عقد، لكنه يمنع اعتبار الشروط كموثقة علنًا.

الخلاصة العملية: لا يجب على المسافرين أن يفترضوا أن رحلة Royal Air Maroc تقدم بالفعل خدمة Wi‑Fi Starlink. يجب الانتظار لإعلان رسمي، ومن الأفضل أن يكون هناك إشارة أثناء الحجز توضح ما إذا كان جهاز الطائرة مجهزًا. ستقوم TAMUSNI بتحديث هذا التحقق فور توفر تواصل مباشر من الشركة أو من Starlink.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ram-starlink-wifi-2026-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-ram-starlink-wifi-2026' AND locale='en';
UPDATE content_translations SET body='Verdict: Several media outlets report an onboard Wi-Fi project targeting 2027, but the available public information does not establish that Royal Air Maroc passengers already have access to Starlink. The reports also conflict over whether the agreement is final.

On 18 August 2026, Africa Intelligence announced that an agreement had been reached between Royal Air Maroc and Starlink after several months of negotiations. According to the outlet, SpaceX’s solution was to equip the entire fleet of the Moroccan airline by 2027.

The next day, Médias24 wrote that an authorized source within Royal Air Maroc had confirmed to it that the service would enter operation from 2027. The outlet notes that such a deployment requires the installation and certification of equipment suited to each type of aircraft. This constraint makes an aircraft-by-aircraft schedule necessary.

A conflicting report was nevertheless published by Assahifa on 18 August. The outlet says it spoke to official sources at the airline, according to whom Royal Air Maroc was still in discussions with several providers and had not made its final choice. Those same sources nevertheless confirmed the objective of launching in-flight connectivity in 2027.

Starlink Aviation relies on a constellation of satellites in low Earth orbit and on equipment installed on board. In practice, availability for a traveler would depend on the aircraft actually equipped, certifications, coverage, rules of use and the commercial offering selected by the airline.

As of 25 September 2026, TAMUSNI did not identify a public announcement from Royal Air Maroc or Starlink specifying a launch date, the aircraft concerned, the routes served, the price or access conditions. This absence of official publication does not prove that no contract exists, but prevents the terms from being considered publicly confirmed.

Practical conclusion: Travelers should not assume that a Royal Air Maroc flight already offers Starlink Wi-Fi. They will need to wait for an official announcement and, ideally, an indication when booking of whether the aircraft operating the flight is equipped. TAMUSNI will update this verification as soon as direct communication from the airline or Starlink is available.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ram-starlink-wifi-2026' AND locale='en' AND body='On 18 August 2026, Africa Intelligence announced that an agreement had been reached between Royal Air Maroc and Starlink after several months of negotiations. According to these media reports, SpaceX’s solution would require the entire fleet of the Moroccan airline to be equipped with Starlink by 2027. The next day, Media24 even wrote that an authorized source within Royal Air Maroc’s arrests confirmed it to be put into service from 2027. The media reminds that such a deployment of the airline requires the installation and certification of equipment suitable for each type of aircraft. This counter-needed calendar made the aircraft a certification of a number of sources still in question. An official, according to the Royal Airways, has been announced by Starbucks, and according to the media, it has not been published.

As of 25 September 2026, TAMUSNI did not identify a public announcement from Royal Air Maroc or Starlink specifying a launch date, aircraft concerned, service lines, price or access conditions. This absence of official publication does not prove that no contract exists, but prevents considering the terms as publicly confirmed. Practical conclusion: Passengers should not assume that a Royal Air Maroc flight already offers Wi-Fi Starlink. It will be necessary to wait for an official announcement and, ideally, an indication when booking that the aircraft on the flight is equipped. TAMUSNI will update this verification as soon as direct communication from the airline or Starlink is available.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ram-starlink-wifi-2026-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-ram-starlink-wifi-2026' AND locale='es';
UPDATE content_translations_extra SET body='Veredicto: varios medios informan de un proyecto de Wi-Fi a bordo previsto para 2027, pero la información pública disponible no permite afirmar que los pasajeros de Royal Air Maroc ya dispongan de Starlink. También se contradicen sobre el carácter definitivo del acuerdo.

El 18 de agosto de 2026, Africa Intelligence anunció que se había concluido un acuerdo entre Royal Air Maroc y Starlink tras varios meses de negociaciones. Según este medio, la solución de SpaceX debía equipar toda la flota de la compañía marroquí de aquí a 2027.

Al día siguiente, Médias24 escribió que una fuente autorizada de Royal Air Maroc le confirmaba la puesta en servicio a partir de 2027. El medio recuerda que tal despliegue exige la instalación y certificación de equipos adaptados a cada tipo de avión. Esta limitación hace necesario un calendario avión por avión.

Sin embargo, Assahifa publicó información contradictoria el 18 de agosto. El medio afirma haber consultado a fuentes oficiales de la compañía, según las cuales Royal Air Maroc seguía negociando con varios proveedores y aún no había tomado una decisión definitiva. Esas mismas fuentes confirmaban, no obstante, el objetivo de lanzar la conectividad a bordo en 2027.

Starlink Aviation se basa en una constelación de satélites en órbita terrestre baja y en equipos instalados a bordo. En la práctica, la disponibilidad para un viajero dependería del avión efectivamente equipado, las certificaciones, la cobertura, las reglas de uso y la oferta comercial elegida por la compañía.

Al 25 de septiembre de 2026, TAMUSNI no identificó ningún comunicado público de Royal Air Maroc o Starlink que especificara una fecha de lanzamiento, los aviones afectados, las rutas atendidas, el precio o las condiciones de acceso. Esta falta de publicación oficial no demuestra que no exista ningún contrato, pero impide considerar los términos como confirmados públicamente.

Conclusión práctica: los viajeros no deben asumir que un vuelo de Royal Air Maroc ya ofrece Wi-Fi Starlink. Habrá que esperar un anuncio oficial y, idealmente, una indicación en el momento de la reserva que precise si el avión del vuelo está equipado. TAMUSNI actualizará esta verificación tan pronto como esté disponible una comunicación directa de la compañía o de Starlink.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ram-starlink-wifi-2026' AND locale='es' AND body='Veredicto sobre la disponibilidad de equipos de conexión a bordo: un proyecto de conexión a tierra a bordo para 2027 ha sido reportado por varios medios, pero la información pública disponible no permite afirmar que los pasajeros de Royal Air Maroc ya tienen Starlink. También están en desacuerdo sobre el carácter definitivo del acuerdo. El 18 de agosto de 2026, Africa Intelligence anunció que un acuerdo había sido concluido entre Royal Air Maroc y Starlink después de varios meses de negociaciones. De acuerdo con este medio, la solución de SpaceX requería la instalación y certificación de la flota de la compañía marroquí para cada tipo de avión. Al día siguiente, incluso Media24 escribió que una fuente autorizada en las detenciones de Royal Air Maroc le confirmó una puesta en servicio a partir de 2027. Los medios de comunicación recuerdan que tal despliegue de los viajes

Hasta el 25 de septiembre de 2026, TAMUSNI no identificó ningún comunicado público de Royal Air Maroc o Starlink que especifique una fecha de lanzamiento, los aviones afectados, las líneas atendidas, el precio o las condiciones de acceso. Esta falta de publicación oficial no demuestra que no existe ningún contrato, pero impide considerar los términos como confirmados públicamente. Conclusión práctica: los viajeros no deben asumir que un vuelo de Royal Air Maroc ya ofrece Wi-Fi Starlink. Habrá que esperar un anuncio oficial y, idealmente, una indicación en el momento de la reserva que indique si el avión del vuelo está equipado. TAMUSNI actualizará esta verificación tan pronto como una comunicación directa de la compañía o Starlink esté disponible.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-ram-starlink-wifi-2026-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-ram-starlink-wifi-2026' AND locale='pt';
UPDATE content_translations_extra SET body='Veredicto: vários meios de comunicação relatam um projeto de Wi-Fi a bordo com previsão para 2027, mas as informações públicas disponíveis não permitem afirmar que os passageiros da Royal Air Maroc já dispõem do Starlink. Elas também se contradizem quanto ao caráter definitivo do acordo.

Em 18 de agosto de 2026, a Africa Intelligence anunciou que um acordo havia sido concluído entre a Royal Air Maroc e a Starlink após vários meses de negociações. Segundo esse veículo, a solução da SpaceX deveria equipar toda a frota da companhia marroquina até 2027.

No dia seguinte, a Médias24 escreveu que uma fonte autorizada da Royal Air Maroc lhe confirmava a entrada em serviço a partir de 2027. O veículo lembra que essa implantação exige a instalação e a certificação de equipamentos adequados a cada tipo de avião. Essa restrição torna necessário um cronograma para cada aeronave.

Uma informação contraditória foi, contudo, publicada pela Assahifa em 18 de agosto. O veículo diz ter consultado fontes oficiais da companhia, segundo as quais a Royal Air Maroc ainda negociava com vários fornecedores e não havia feito sua escolha definitiva. Essas mesmas fontes confirmavam, contudo, o objetivo de lançar a conectividade em voo em 2027.

O Starlink Aviation baseia-se em uma constelação de satélites em órbita terrestre baixa e em equipamentos instalados a bordo. Na prática, a disponibilidade para um viajante dependeria do avião efetivamente equipado, das certificações, da cobertura, das regras de uso e da oferta comercial escolhida pela companhia.

Em 25 de setembro de 2026, a TAMUSNI não identificou nenhuma comunicação pública da Royal Air Maroc ou da Starlink especificando uma data de lançamento, os aviões envolvidos, as rotas atendidas, o preço ou as condições de acesso. Esta ausência de publicação oficial não prova que nenhum contrato exista, mas impede que os termos sejam considerados publicamente confirmados.

Conclusão prática: os viajantes não devem presumir que um voo da Royal Air Maroc já oferece o Wi-Fi Starlink. Será preciso esperar um anúncio oficial e, idealmente, uma indicação no momento da reserva que esclareça se o avião do voo está equipado. A TAMUSNI atualizará esta verificação assim que houver uma comunicação direta da companhia ou da Starlink.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-ram-starlink-wifi-2026' AND locale='pt' AND body='Veredicto sobre a disponibilidade de equipamentos de conectividade terrestre em 2027 é relatado por vários meios de comunicação, mas as informações públicas disponíveis não permitem afirmar que os passageiros da Royal Air Maroc já possuem o Starlink. Eles também discordam sobre o caráter definitivo do acordo. Em 18 de agosto de 2026, a Africa Intelligence anunciou que um acordo havia sido concluído entre a Royal Air Maroc e a Starlink após vários meses de negociações. De acordo com esses meios de comunicação, a solução da SpaceX exige a instalação e a certificação de equipamentos adequados para cada tipo de aeronave da companhia marroquina até 2027. No dia seguinte, a Médias24 escreveu que uma fonte autorizada na Royal Air Maroc confirmou uma colocação em serviço a partir de 2027. A mídia lembra que

Em 25 de setembro de 2026, a TAMUSNI não identificou nenhuma comunicação pública da Royal Air Maroc ou da Starlink especificando uma data de lançamento, os aviões envolvidos, as linhas servidas, o preço ou as condições de acesso. Esta ausência de publicação oficial não prova que nenhum contrato existe, mas impede que os termos sejam considerados como publicamente confirmados. Conclusão prática: os viajantes não devem assumir que um voo da Royal Air Maroc já oferece o Wi-Fi Starlink. Deverá esperar um anúncio oficial e, idealmente, uma indicação no momento da reserva indicando se o avião do voo está equipado.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='ar';
UPDATE content_translations SET body='الروبوت أردان، المصمم من قبل شركة فيرن روبوتكس، يوصف بأنه ذو مظهر غير مخيف ومصمم ليكون سهل الاستخدام. يهدف إلى جعل الأتمتة عملية للشركات اليومية، دون التكاليف أو التعقيد أو المظهر المخيف للروبوتات الصناعية التقليدية. يذكر المقال أيضًا تطورات أخرى في مجال الروبوتات، مثل روبوت للوجه يعيد إنشاء بنية الوجه البشري وروبوت يمكنه التعامل مع الأشياء الهشة. قد يكون للتطورات في مجال الروبوتات تأثير كبير على الصناعة، وقد تجعل الأتمتة أكثر إتاحة للشركات اليومية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='ar' AND body='الروبوت أردان، المصمم من قبل شركة فيرن روبوتكس، يوصف بأنه ذو مظهر غير مخيف ومصمم ليكون ودودًا. يهدف إلى جعل الأتمتة عملية للشركات اليومية، دون التكاليف أو التعقيد أو المظهر المخيف للروبوتات الصناعية التقليدية. يذكر المقال أيضًا تطورات أخرى في مجال الروبوتات، مثل روبوت وجه يعيد إنشاء الهيكل الوجهى البشري وروبوت يمكنه التعامل مع الأشياء الهشة. التطورات في مجال الروبوتات لديها القدرة على أن يكون لها تأثير كبير على الصناعة وجعل الأتمتة أكثر وصولاً للشركات اليومية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e-en',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='en';
UPDATE content_translations SET body='The Ardan robot, designed by Verne Robotics, is described as having a non-intimidating appearance and a user-friendly design. It is intended to make automation practical for everyday businesses, without the costs, complexity, or intimidating appearance of conventional industrial robots. The article also mentions other developments in robotics, such as a facial robot that recreates the human facial structure and a robot that can manipulate fragile objects. Robotics developments have the potential to have a significant impact on the industry and to make automation more accessible to everyday businesses.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='en' AND body='The Ardan robot, designed by Verne Robotics, is described as having a non-intimidating appearance and being designed to be user-friendly. It is intended to make automation practical for everyday businesses, without the costs, complexity, or intimidating appearance of conventional industrial robots. The article also mentions other developments in robotics, such as a facial robot that recreates the human facial structure and a robot that can manipulate fragile objects. Robotics developments have the potential to have a significant impact on the industry and to make automation more accessible to everyday businesses.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='es';
UPDATE content_translations_extra SET title='Vídeo del viernes: el robot que querrás abrazar',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='es' AND title='Viernes Video: El Robot que Querrás Abrazar';
UPDATE content_translations_extra SET body='El robot Ardan, diseñado por Verne Robotics, se describe como un robot de apariencia no intimidante y diseñado para ser fácil de usar. Está destinado a hacer más práctica la automatización para las empresas del día a día, sin los costos, la complejidad o la apariencia intimidante de los robots industriales convencionales. El artículo también menciona otros desarrollos en robótica, como un robot facial que recrea la estructura facial humana y un robot que puede manipular objetos frágiles. Los desarrollos en robótica tienen el potencial de tener un impacto significativo en la industria y de hacer que la automatización sea más accesible para las empresas del día a día.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='es' AND body='El robot Ardan, diseñado por Verne Robotics, se describe como teniendo una apariencia no intimidante y estando diseñado para ser amigable. Está destinado a hacer que la automatización sea práctica para las empresas del día a día, sin los costos, la complejidad o la apariencia intimidante de los robots industriales convencionales. El artículo también menciona otros desarrollos en robótica, como un robot facial que recrea la estructura facial humana y un robot que puede manipular objetos frágiles. Los desarrollos en robótica tienen el potencial de tener un impacto significativo en la industria y de hacer que la automatización sea más accesible para las empresas del día a día.';
UPDATE content_translations_extra SET summary='El robot Ardan, diseñado por Verne Robotics, se describe como un robot de apariencia no intimidante y diseñado para ser fácil de usar. El artículo también menciona otros desarrollos en robótica, como un robot facial que recrea la estructura facial humana y un robot que puede recoger objetos suaves y frágiles.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='es' AND summary='El robot Ardan, diseñado por Verne Robotics, se describe como tener una apariencia no intimidante y estar diseñado para ser fácil de usar. El artículo también menciona otros desarrollos en robótica, como un robot facial que recrea la estructura facial humana y un robot que puede recoger objetos suaves y frágiles.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='pt';
UPDATE content_translations_extra SET body='O robô Ardan, projetado pela Verne Robotics, é descrito como tendo uma aparência não intimidante e sendo projetado para ser fácil de usar. Ele se destina a tornar a automação prática para as empresas do dia a dia, sem os custos, a complexidade ou a aparência intimidante dos robôs industriais convencionais. O artigo também menciona outros desenvolvimentos em robótica, como um robô facial que recria a estrutura facial humana e um robô que pode manipular objetos frágeis. Os desenvolvimentos em robótica têm o potencial de ter um impacto significativo na indústria e de tornar a automação mais acessível às empresas do dia a dia.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='1eb122e6-4f06-4f3b-9cec-f1c853ecaf4e' AND locale='pt' AND body='O robô Ardan, projetado pela Verne Robotics, é descrito como tendo uma aparência não intimidante e sendo projetado para ser amigável. Ele é destinado a tornar a automação prática para as empresas do dia a dia, sem os custos, a complexidade ou a aparência intimidante dos robôs industriais convencionais. O artigo também menciona outros desenvolvimentos em robótica, como um robô facial que recria a estrutura facial humana e um robô que pode manipular objetos frágeis. Os desenvolvimentos em robótica têm o potencial de ter um impacto significativo na indústria e de tornar a automação mais acessível às empresas do dia a dia.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-73050090-934b-4f99-98c1-71fea696122e-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='ar';
UPDATE content_translations SET excerpt='تم اكتشاف ثغرة في برنامج AutomationDirect C-More EA9، قد تسمح للمهاجمين بإفساد ذاكرة التطبيق والتسبب في عدم استقرار أو تعطل.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='ar' AND excerpt='تم اكتشاف ثغرة في برنامج AutomationDirect C-More EA9، قد تسمح للمهاجمين بتعطيل ذاكرة التطبيق وتسبب عدم استقرار أو تعطل.';
UPDATE content_translations SET body='قد تسمح الثغرة في برنامج AutomationDirect C-More EA9 للمهاجمين بإفساد ذاكرة التطبيق والتسبب في عدم استقرار أو تعطل، ما قد يؤدي إلى تنفيذ تعليمات برمجية عشوائية. تؤثر الثغرة على الإصدارات <=V6.80 من برنامج C-More EA9. تم الإبلاغ عن هذه الثغرة مع درجة CVSS 7,8. لم يتم الإبلاغ عن أي استغلال عام معروف يستهدف هذه الثغرات تحديدًا لدى CISA حتى الآن.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='ar' AND body='قد تسمح الثغرة في برنامج AutomationDirect C-More EA9 للمهاجمين بتعطيل ذاكرة التطبيق وتسبب عدم استقرار أو تعطل، ما قد يؤدي إلى تنفيذ كود عشوائي. تؤثر الثغرة على الإصدارات <=V6.80 من برنامج C-More EA9. تم الإبلاغ عن هذه الثغرة مع درجة CVSS 7,8. لم يتم الإبلاغ عن أي استغلال عام معروف يستهدف هذه الثغرات تحديدًا لدى CISA حتى الآن.';
UPDATE content_translations SET summary='تؤثر الثغرة على الإصدارات <=V6.80 من برنامج C-More EA9.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='ar' AND summary='تأثر الثغرة الإصدارات <=V6.80 من برنامج C-More EA9.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-73050090-934b-4f99-98c1-71fea696122e-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='es';
UPDATE content_translations_extra SET body='La vulnerabilidad en el software AutomationDirect C-More EA9 podría permitir a los atacantes corromper la memoria de la aplicación y causar una inestabilidad o un fallo, potencialmente provocando la ejecución de código arbitrario. La vulnerabilidad afecta a las versiones <=V6.80 del software C-More EA9. Esta vulnerabilidad ha sido reportada con un puntaje CVSS de 7,8. No se ha reportado ninguna explotación pública conocida que apunte específicamente a estas vulnerabilidades a CISA hasta la fecha.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='es' AND body='La vulnerabilidad en el software AutomationDirect C-More EA9 podría permitir a los atacantes corromper la memoria de la aplicación y causar una inestabilidad o un fallo, potencialmente provocando la ejecución de código arbitrario. La vulnerabilidad afecta a las versiones <=V6.80 del software C-More EA9. Esta vulnerabilidad ha sido reportada con un puntaje CVSS de 7,8. No se ha reportado ninguna explotación pública conocida que apunte específicamente a estas vulnerabilidades al CISA hasta la fecha.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-73050090-934b-4f99-98c1-71fea696122e-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='pt';
UPDATE content_translations_extra SET body='A vulnerabilidade no software AutomationDirect C-More EA9 pode permitir que atacantes corrompam a memória do aplicativo e causem instabilidade ou crash, potencialmente resultando em execução de código arbitrário. A vulnerabilidade afeta as versões <=V6.80 do software C-More EA9. Esta vulnerabilidade foi relatada com uma pontuação CVSS de 7,8. Nenhuma exploração pública conhecida que vise especificamente essas vulnerabilidades foi relatada à CISA até o momento.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='73050090-934b-4f99-98c1-71fea696122e' AND locale='pt' AND body='A vulnerabilidade no software AutomationDirect C-More EA9 pode permitir que atacantes corrompam a memória do aplicativo e causem instabilidade ou crash, potencialmente resultando em execução de código arbitrário. A vulnerabilidade afeta as versões <=V6.80 do software C-More EA9. Esta vulnerabilidade foi relatada com uma pontuação CVSS de 7,8. Nenhuma exploração pública conhecida que vise especificamente essas vulnerabilidades foi relatada ao CISA até o momento.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-webb-ic348-ar',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations WHERE content_id='news-webb-ic348' AND locale='ar';
UPDATE content_translations SET title='ويب يوسع نطاق البحث عن الأقزام البنية إلى كتلتين من كتلة المشتري',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='ar' AND title='ويبّ يبعد البحث عن الكواكب البنية إلى كتلتين من المشتري';
UPDATE content_translations SET excerpt='في IC 348، يكتشف ويب أقزامًا بنية منخفضة الكتلة جدًا. يساعد الجمع بين التصوير والتحليل الطيفي على استكشاف الحد الأدنى لتكوين النجوم.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='ar' AND excerpt='في IC 348، يكتشف ويبّ ضئعات بنية ذات كتلة منخفضة جداً. تساعد مزيج التصوير والمطيافية على استكشاف الحد الأدنى لتكوين النجوم.';
UPDATE content_translations SET body='## منطقة تولد فيها النجوم والأجرام الخفيفة جدًا

تضم منطقة IC 348، التي تبعد نحو 1,000 سنة ضوئية في كوكبة برساوس، نجومًا فتية وغازًا وغبارًا. وتُستخدم مشاهدات تلسكوب جيمس ويب الفضائي فيها أيضًا للبحث عن الأقزام البنية، وهي أجرام تتشكل مثل النجوم، لكن كتلتها لا تكفي لاستمرار اندماج الهيدروجين فيها زمنًا طويلًا.

## كتل قريبة من الحد المدروس

تفيد ناسا بأن مشاهدات ويب الحديثة في IC 348 حددت أقزامًا بنية تبلغ كتلة بعضها نحو ضعفي كتلة المشتري. وكانت دراسة سابقة للمنطقة نفسها قد خفضت الحد المرصود إلى ما بين ثلاث وأربع كتل للمشتري. وتجمع الحملة الجديدة بين صور NIRCam ومشاهدات طيفية بأداة NIRSpec لتوصيف الأجرام المرشحة.

## لماذا يهم التحليل الطيفي؟

لا تكفي الصورة لتحديد طبيعة جرم خافت. فالألوان والسطوع يساعدان على اختيار الأجرام المرشحة، ثم تساعد الأطياف على تقييد تقديرات خصائصها وكتلتها. ولا تجعل هذه الطريقة الأجرام كواكب تائهة، بل تختبر الحد الأدنى لكتلة الأجرام التي تنتجها آليات تشكل النجوم.

## ما الذي يختبره هذا الاكتشاف؟

تحاول النماذج فهم مدى قدرة تفتت السحب على تكوين أجرام منفردة منخفضة الكتلة. وتعرض مصادر ناسا هذه الأجرام بوصفها تحديًا لسيناريوهات التشكل، إذ تقل كتلتها عن كثير من الأجرام المدروسة سابقًا. لكن تفسيرها لا يزال يعتمد على النماذج والعمر المفترض للمجموعة والبيانات الإضافية.

## سؤال أوسع من الصورة

تكمن القيمة العلمية لـ IC 348 في مقارنتها بمناطق أخرى لتشكل النجوم. فمن خلال جمع مشاهدات متجانسة، يستطيع الباحثون تحديد ما إذا كانت هذه الأجرام الخفيفة جدًا نادرة، أو مرتبطة ببيئة معينة، أو تمثل حدًا أعم. ويوفر ويب قياسًا أدق، لكنه لا يحسم وحده النقاش حول أصل الأقزام البنية.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='ar' AND body='## منطقة تولد فيها النجوم والأجسام خفيفة جدًا\n\nتقع منطقة IC 348 على بعد نحو 1,000 سنة ضوئية في كوكبة بيرسيوس، وتضم نجومًا شابة، غازًا، وغبارًا. تُستخدم ملاحظات تلسكوب جيمس ويب الفضائي هناك أيضًا للبحث عن الكواكب البنية: أجسام تشبه النجوم في تكوينها، لكنها لا تملك كتلة كافية للحفاظ على اندماج الهيدروجين بشكل دائم.\n\n## كتل قريبة من الحد المدروس\n\nأفادت وكالة ناسا أن الملاحظات الأخيرة لتلسكوب ويب في IC 348 حددت كواكبًا بنية كتلها تصل إلى حوالي ضعف كتلة المشتري. كانت دراسة سابقة في نفس المنطقة قد خفضت الحد الملاحظ إلى ما يقارب ثلاث إلى أربع كتل للمشتري. تجمع الحملة الجديدة بين تصوير NIRCam والملاحظات الطيفية NIRSpec لتوصيف المرشحين.\n\n## لماذا تُعد الطيفية مهمة\n\nلا تكفي الصورة لتحديد طبيعة جسم ضعيف. الألوان والسطوع تسمح باختيار المرشحين؛ ثم تساعد الطيفات في تحديد خصائصهم وكتلتهم. لا تحول هذه الطريقة هذه الأجسام إلى كواكب متجولة، بل تختبر بالعكس الحد الأدنى للأجسام التي تنتجها آليات تكوين النجوم.

## ما يختبره النتيجة

تسعى النماذج إلى فهم مدى قدرة تجزئة السحب على خلق كائنات معزولة ذات كتلة منخفضة. تُقدّم مصادر NASA هذه الكائنات كخطر على سيناريوهات التكوين: فهي أقل كتلة من العديد من الكائنات التي تمت دراستها سابقًا، لكن تفسيرها لا يزال يعتمد على النماذج، والعمر المفترض للمجموعة، والبيانات الإضافية.

## سؤال أوسع من التصوير الفوتوغرافي

القيمة العلمية لـ IC 348 تكمن في المقارنة مع مناطق أخرى لتكوين النجوم. من خلال تجميع ملاحظات متجانسة، يمكن للفرق تحديد ما إذا كانت هذه الكائنات خفيفة الوزن جدًا نادرة، مرتبطة ببيئة معينة، أو تمثل حدًا أكثر عمومية. Webb يقدم قياسًا أدق؛ لكنه لا يُغلق النقاش وحده حول أصل نباتات بنية.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-webb-ic348-es',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-webb-ic348' AND locale='es';
UPDATE content_translations_extra SET title='Webb amplía la búsqueda de enanas marrones hasta dos masas de Júpiter',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='es' AND title='Webb retrasa la búsqueda de enanas marrones hasta dos masas de Júpiter';
UPDATE content_translations_extra SET excerpt='En IC 348, Webb detecta enanas marrones de muy baja masa. La combinación de imagen y espectroscopía ayuda a explorar el límite inferior de la formación estelar.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='es' AND excerpt='En la región de formación estelar IC 348, los astrónomos han identificado objetos menos masivos que los accesibles a los estudios anteriores.';
UPDATE content_translations_extra SET body='## Una región donde nacen estrellas y objetos muy ligeros

La región IC 348, situada a unas 1 000 años luz en la constelación de Perseo, alberga estrellas jóvenes, gas y polvo. Las observaciones del telescopio espacial James Webb también se utilizan allí para buscar enanas marrones: objetos que se forman como estrellas, pero cuya masa es demasiado baja para mantener la fusión del hidrógeno durante largos períodos.

## Masas cercanas al límite estudiado

La NASA informa de que las recientes observaciones de Webb en IC 348 han identificado enanas marrones cuya masa alcanza aproximadamente el doble de la de Júpiter. Un estudio anterior de esta misma región ya había reducido el umbral observado a entre tres y cuatro masas de Júpiter. La nueva campaña combina imágenes de NIRCam y observaciones espectroscópicas de NIRSpec para caracterizar a los candidatos.

## Por qué importa la espectroscopía

Una imagen no basta para determinar la naturaleza de un objeto tenue. Los colores y el brillo permiten seleccionar candidatos; los espectros ayudan después a restringir las estimaciones de sus propiedades y su masa. Este método no convierte estos objetos en planetas errantes: por el contrario, pone a prueba el límite inferior de los objetos producidos por los mecanismos de formación estelar.

## Lo que el resultado pone a prueba

Los modelos buscan comprender hasta qué punto la fragmentación de las nubes puede crear objetos aislados de baja masa. Las fuentes de la NASA presentan estos objetos como un desafío para los escenarios de formación: son menos masivos que muchos objetos estudiados anteriormente, pero su interpretación sigue dependiendo de los modelos, de la edad supuesta del grupo y de datos adicionales.

## Una pregunta más amplia que la fotografía

El valor científico de IC 348 reside en la comparación con otras regiones de formación estelar. Al acumular observaciones homogéneas, los equipos pueden determinar si estos objetos muy ligeros son raros, están vinculados a un entorno particular o representan un límite más general. Webb aporta una medición más precisa; por sí solo no zanja el debate sobre el origen de las enanas marrones.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='es' AND body='La ESA presentó el 15 de septiembre de 2026 una amplia imagen de la región de formación estelar IC 348 obtenida con el telescopio espacial James Webb.

Situada a aproximadamente 1 000 años luz en la constelación de Perseo, esta región contiene jóvenes estrellas y objetos demasiado poco masivos para mantener de manera sostenible la fusión del hidrógeno.

El equipo del programa de observación 4866 buscaba precisamente esas enanas marrones.

Según el ESA, los datos permitieron identificar objetos que alcanzan solo el doble de la masa de Júpiter, lo que amplía el estudio hacia una gama de masas más baja.

Una enana marrón no es un planeta en el sentido habitual del término, incluso cuando su masa se acerca a ese rango. Se forma por el colapso de una nube de materia, como una estrella, pero no posee una masa suficiente para convertirse en una estrella ordinaria.

El desafío científico va más allá de la imagen espectacular. Al comparar la población de objetos de masa planetaria entre varias regiones, los astrónomos buscan comprender hasta qué punto el proceso de formación estelar puede producir pequeños cuerpos aislados.

El resultado presentado está vinculado a un programa científico preciso. No significa que Webb haya descubierto un nuevo planeta habitable ni que haya fotografiado directamente el nacimiento completo de una estrella.';
INSERT OR IGNORE INTO content_revisions(id,content_id,editor_user_id,snapshot_json,created_at) SELECT 'translation-qa-2027-news-webb-ic348-pt',content_id,NULL,json_object('kind','translation','locale',locale,'title',title,'excerpt',excerpt,'body',body,'summary',summary),strftime('%Y-%m-%dT%H:%M:%fZ','now') FROM content_translations_extra WHERE content_id='news-webb-ic348' AND locale='pt';
UPDATE content_translations_extra SET title='Webb amplia a busca por anãs marrons até duas massas de Júpiter',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='pt' AND title='Webb retarda a busca por anões marrons até duas massas de Júpiter';
UPDATE content_translations_extra SET excerpt='Em IC 348, Webb detecta anãs marrons de massa muito baixa. A combinação de imagens e espectroscopia ajuda a explorar o limite inferior da formação estelar.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='pt' AND excerpt='Na região de formação estelar IC 348, astrônomos identificaram objetos menos massivos do que os acessíveis aos estudos anteriores.';
UPDATE content_translations_extra SET body='## Uma região onde nascem estrelas e objetos muito leves

A região IC 348, situada a cerca de 1.000 anos‑luz na constelação de Perseu, abriga estrelas jovens, gás e poeira. As observações do telescópio espacial James Webb também são usadas ali para buscar anãs marrons: objetos que se formam como estrelas, mas têm massa insuficiente para sustentar a fusão do hidrogênio por longos períodos.

## Massas próximas do limite estudado

A NASA relata que as observações recentes do Webb em IC 348 identificaram anãs marrons cuja massa chega a cerca do dobro da massa de Júpiter. Um estudo anterior dessa mesma região já havia reduzido o limite observado para três a quatro massas de Júpiter. A nova campanha combina imagens da NIRCam e observações espectroscópicas do NIRSpec para caracterizar os candidatos.

## Por que a espectroscopia importa

Uma imagem não basta para determinar a natureza de um objeto tênue. As cores e o brilho permitem selecionar candidatos; os espectros ajudam então a restringir as estimativas de suas propriedades e massa. Esse método não transforma esses objetos em planetas errantes: pelo contrário, testa o limite inferior dos objetos produzidos pelos mecanismos de formação estelar.

## O que o resultado testa

Os modelos procuram entender até que ponto a fragmentação das nuvens pode criar objetos isolados de baixa massa. As fontes da NASA apresentam esses objetos como um desafio aos cenários de formação: eles são menos massivos do que muitos objetos estudados anteriormente, mas sua interpretação ainda depende dos modelos, da idade presumida do grupo e de dados adicionais.

## Uma questão mais ampla que a fotografia

O valor científico de IC 348 está na comparação com outras regiões de formação estelar. Ao acumular observações homogêneas, as equipes podem determinar se esses objetos muito leves são raros, ligados a um ambiente específico ou representativos de um limite mais geral. O Webb fornece uma medição mais precisa; sozinho, não encerra o debate sobre a origem das anãs marrons.',updated_at=strftime('%Y-%m-%dT%H:%M:%fZ','now') WHERE content_id='news-webb-ic348' AND locale='pt' AND body='A ESA apresentou, em 15 de setembro de 2026, uma ampla imagem da região de formação estelar IC 348 obtida com o telescópio espacial James Webb.

Localizada a cerca de 1.000 anos‑luz na constelação de Perseu, essa região contém jovens estrelas e objetos muito pouco massivos para manter de forma duradoura a fusão de hidrogênio.

A equipe do programa de observação 4866 estava procurando precisamente esses anões marrons.

Segundo a ESA, os dados permitiram identificar objetos que atingem apenas o dobro da massa de Júpiter, o que expande o estudo para uma gama de massas mais baixa.

Um anão marrom não é um planeta no sentido habitual do termo, mesmo quando sua massa se aproxima disso.

Ele se forma pela contração de uma nuvem de matéria, como uma estrela, mas não possui massa suficiente para se tornar uma estrela comum.

O desafio científico vai além da imagem espetacular.

Ao comparar a população de objetos de massa planetária entre várias regiões, os astrônomos procuram entender até onde o processo de formação estelar pode produzir pequenos corpos isolados.

O resultado apresentado está relacionado a um programa científico específico.

Não significa que o Webb tenha descoberto um novo planeta habitável nem que tenha fotografado diretamente o nascimento completo de uma estrela.';
