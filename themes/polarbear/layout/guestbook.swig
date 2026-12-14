{% extends '_layout.swig' %}
{% block content %}
  <article class="post page-guestbook">
    <header class="post-header"><h1 class="post-title">{{ page.title || 'Guestbook' }}</h1></header>
    <div class="post-content">{{ page.content | safe }}</div>
    {% if page.atabook %}
      {# Keep the iframe below Atabook’s 768px breakpoint for its fluid layout. #}
      <iframe class="guestbook-frame" title="Guestbook" width="760" height="680"
              style="display:block;width:100%;max-width:760px;height:80vh;min-height:620px;margin:0 auto;border:0"
              src="https://{{ page.atabook | escape }}.atabook.org/"></iframe>
      <p><a href="https://{{ page.atabook | escape }}.atabook.org/">Open guestbook in a new tab</a></p>
    {% else %}
      {% include '_partial/guestbook_cusdis.swig' %}
    {% endif %}
  </article>
{% endblock %}
