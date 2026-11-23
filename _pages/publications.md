---
title: "Publications"
layout: page
permalink: /publications/
---

# Publications

<input type="text" class="pub-search" id="pubSearch" placeholder="Filter by title, author, or year...">

<div class="section-card" id="pubList">
<h2>Science of science and AI</h2>

{% bibliography --query @*[group=scisci] %}

<h2>Working papers</h2>

<ol class="bibliography">
{% for wp in site.data.working_papers %}
<li><div class="pub-entry" data-pub-searchable>
  <div class="text-justify">{{ wp.authors }} {{ wp.title }}. <i>Working paper</i>.</div>
  {% if wp.equal %}<div class="pub-notes"><span class="pub-equal">{{ wp.equal }}</span></div>{% endif %}
  {% if wp.card %}<div class="pub-actions"><a href="{{ '/research/#' | append: wp.card | relative_url }}" class="btn-pill btn-link">About this paper</a></div>{% endif %}
</div></li>
{% endfor %}
</ol>

<h2>Earlier work in machine learning</h2>

{% bibliography --query @*[group=ml] %}
</div>
