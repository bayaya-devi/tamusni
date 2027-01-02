INSERT OR IGNORE INTO pro_resources(id,service,kind,locale,title,body,status,created_at,updated_at) VALUES
('campus-fr-evaluation','campus','worksheet','fr','Atelier — Mesurer une erreur de modèle','Définissez une tâche de classement et préparez un jeu de test indépendant. Pour chaque exemple, notez la classe attendue et la classe proposée par le modèle.

Comptez les faux positifs et les faux négatifs. Expliquez quelle erreur serait la plus coûteuse dans votre contexte et pourquoi. Recommencez sur des exemples issus de situations différentes.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-fr-access','campus','worksheet','fr','Fiche — Tester une interface au clavier','Ouvrez une page sans utiliser la souris. Parcourez les liens et les champs avec Tab et revenez avec Majuscule + Tab. Vérifiez que le focus reste visible.

Essayez d’ouvrir et de fermer les menus au clavier. Notez les commandes inaccessibles et proposez une correction pour chacune. Les essais automatisés complètent cette vérification.

Source : https://www.w3.org/TR/WCAG22/','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-fr-quiz','campus','quiz','fr','Quiz — Évaluer un système d’IA','{"question": "Pourquoi garder un jeu de test séparé ?", "options": ["Pour estimer la performance sur des exemples non vus", "Pour augmenter artificiellement le score", "Pour remplacer les données d’entraînement"], "answer": 0, "explanation": "Un jeu indépendant aide à mesurer la généralisation. Il doit aussi représenter les usages attendus.", "source": "https://www.nist.gov/itl/ai-risk-management-framework"}','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('premium-fr-security','premium','dossier','fr','Dossier — Vérifier les accès à une application','Commencez par dresser la liste des rôles et des ressources accessibles. Une interface qui masque un bouton ne suffit pas à protéger une ressource. Le serveur doit vérifier les droits à chaque requête.

Testez avec deux comptes de recette appartenant à des organisations différentes. Une demande portant sur la ressource de l’autre organisation doit être refusée. Consignez le résultat et vérifiez aussi les téléchargements de documents.

Une revue régulière des droits aide à repérer les accès devenus inutiles. Conservez des journaux limités aux informations nécessaires à l’enquête.

Source : https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-en-evaluation','campus','worksheet','en','Workshop — Measure model errors','Define a classification task and prepare an independent test set. For each example, record the expected class and the class returned by the model.

Count false positives and false negatives. Explain which error would be more costly in your context and why. Repeat the exercise on examples from different situations.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-en-access','campus','worksheet','en','Worksheet — Test a keyboard interface','Open a page without using a mouse. Move through links and fields with Tab and go back with Shift + Tab. Check that focus remains visible.

Try opening and closing menus with the keyboard. Record inaccessible controls and propose a correction for each. Automated checks complement this review.

Source : https://www.w3.org/TR/WCAG22/','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-en-quiz','campus','quiz','en','Quiz — Evaluate an AI system','{"question": "Why keep a separate test set?", "options": ["To estimate performance on unseen examples", "To inflate the score", "To replace training data"], "answer": 0, "explanation": "An independent set helps measure generalization. It should also represent the intended uses.", "source": "https://www.nist.gov/itl/ai-risk-management-framework"}','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('premium-en-security','premium','dossier','en','Dossier — Review application access','List roles and the resources they can access. Hiding a button in the interface does not protect a resource. The server must check permissions on every request.

Use two test accounts from different organizations. A request for the other organization’s resource should be denied. Record the result and include document downloads in the review.

Regular access reviews help identify permissions that are no longer needed. Keep logs limited to information necessary for investigation.

Source : https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-ar-evaluation','campus','worksheet','ar','ورشة — قياس أخطاء النموذج','حدد مهمة تصنيف وأعد مجموعة اختبار مستقلة. سجل لكل مثال الفئة المتوقعة والفئة التي يقترحها النموذج.

احسب النتائج الإيجابية والسلبية الخاطئة. اشرح أي خطأ ستكون كلفته أكبر في سياقك ولماذا. كرر التمرين على أمثلة من مواقف مختلفة.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-ar-access','campus','worksheet','ar','ورقة عمل — اختبار الواجهة بلوحة المفاتيح','افتح صفحة دون استخدام الفأرة. تنقل بين الروابط والحقول بمفتاح Tab وارجع باستخدام Shift + Tab. تحقق من بقاء مؤشر التركيز واضحاً.

حاول فتح القوائم وإغلاقها بلوحة المفاتيح. سجل عناصر التحكم التي لا يمكن الوصول إليها واقترح تصحيحاً لكل منها. تكمل الاختبارات الآلية هذه المراجعة.

Source : https://www.w3.org/TR/WCAG22/','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-ar-quiz','campus','quiz','ar','اختبار — تقييم نظام ذكاء اصطناعي','{"question": "لماذا نحتفظ بمجموعة اختبار منفصلة؟", "options": ["لتقدير الأداء على أمثلة جديدة", "لرفع النتيجة اصطناعياً", "لاستبدال بيانات التدريب"], "answer": 0, "explanation": "تساعد المجموعة المستقلة على قياس التعميم، وينبغي أن تمثل الاستخدامات المتوقعة.", "source": "https://www.nist.gov/itl/ai-risk-management-framework"}','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('premium-ar-security','premium','dossier','ar','ملف — مراجعة صلاحيات التطبيق','حدد الأدوار والموارد التي يمكنها الوصول إليها. إخفاء زر في الواجهة لا يحمي المورد. يجب أن يتحقق الخادم من الصلاحيات في كل طلب.

استخدم حسابي اختبار من مؤسستين مختلفتين. يجب رفض طلب مورد يخص المؤسسة الأخرى. سجل النتيجة وراجع أيضاً تنزيل المستندات.

تساعد المراجعة الدورية على اكتشاف الصلاحيات التي لم تعد ضرورية. اقتصر في السجلات على المعلومات اللازمة للتحقيق.

Source : https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-es-evaluation','campus','worksheet','es','Taller — Medir errores de un modelo','Define una tarea de clasificación y prepara un conjunto de prueba independiente. Para cada ejemplo, anota la clase esperada y la propuesta por el modelo.

Cuenta los falsos positivos y negativos. Explica qué error sería más costoso en tu contexto y por qué. Repite el ejercicio con ejemplos de situaciones diferentes.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-es-access','campus','worksheet','es','Ficha — Probar una interfaz con teclado','Abre una página sin usar el ratón. Recorre enlaces y campos con Tab y vuelve con Mayús + Tab. Comprueba que el foco siga visible.

Intenta abrir y cerrar menús con el teclado. Registra los controles inaccesibles y propone una corrección para cada uno. Las pruebas automáticas complementan esta revisión.

Source : https://www.w3.org/TR/WCAG22/','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-es-quiz','campus','quiz','es','Cuestionario — Evaluar un sistema de IA','{"question": "¿Por qué mantener un conjunto de prueba separado?", "options": ["Para estimar el rendimiento con ejemplos nuevos", "Para inflar la puntuación", "Para sustituir los datos de entrenamiento"], "answer": 0, "explanation": "Un conjunto independiente ayuda a medir la generalización y debe representar los usos previstos.", "source": "https://www.nist.gov/itl/ai-risk-management-framework"}','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('premium-es-security','premium','dossier','es','Dossier — Revisar accesos a una aplicación','Enumera los roles y los recursos accesibles. Ocultar un botón en la interfaz no protege el recurso. El servidor debe comprobar los permisos en cada solicitud.

Usa dos cuentas de prueba de organizaciones distintas. Una solicitud de recursos de la otra organización debe rechazarse. Registra el resultado e incluye las descargas.

Las revisiones periódicas ayudan a detectar permisos innecesarios. Limita los registros a la información necesaria para investigar.

Source : https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-pt-evaluation','campus','worksheet','pt','Oficina — Medir erros de um modelo','Define uma tarefa de classificação e prepara um conjunto de teste independente. Para cada exemplo, regista a classe esperada e a proposta pelo modelo.

Conta os falsos positivos e negativos. Explica qual dos erros seria mais dispendioso no teu contexto e porquê. Repete o exercício com exemplos de situações diferentes.

Source : https://www.nist.gov/itl/ai-risk-management-framework','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-pt-access','campus','worksheet','pt','Ficha — Testar uma interface com teclado','Abre uma página sem usar o rato. Percorre as ligações e os campos com Tab e regressa com Shift + Tab. Verifica se o foco permanece visível.

Tenta abrir e fechar menus com o teclado. Regista os controlos inacessíveis e propõe uma correção para cada um. Os testes automáticos complementam esta revisão.

Source : https://www.w3.org/TR/WCAG22/','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('campus-pt-quiz','campus','quiz','pt','Questionário — Avaliar um sistema de IA','{"question": "Por que manter um conjunto de teste separado?", "options": ["Para estimar o desempenho em exemplos novos", "Para inflacionar a pontuação", "Para substituir os dados de treino"], "answer": 0, "explanation": "Um conjunto independente ajuda a medir a generalização e deve representar os usos previstos.", "source": "https://www.nist.gov/itl/ai-risk-management-framework"}','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z'),
('premium-pt-security','premium','dossier','pt','Dossiê — Rever acessos a uma aplicação','Lista os papéis e os recursos acessíveis. Ocultar um botão na interface não protege o recurso. O servidor deve verificar as permissões em cada pedido.

Usa duas contas de teste de organizações diferentes. Um pedido de recursos da outra organização deve ser recusado. Regista o resultado e inclui os descarregamentos.

As revisões periódicas ajudam a identificar permissões desnecessárias. Limita os registos à informação necessária para investigar.

Source : https://cheatsheetseries.owasp.org/cheatsheets/Authorization_Cheat_Sheet.html','published','2027-01-02T00:00:00Z','2027-01-02T00:00:00Z');
