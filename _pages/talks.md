---
title: "Talks"
layout: page
permalink: /talks/
---

# Talks

{% assign invited = site.data.talks | where: "type", "invited" %}
{% assign contributed = site.data.talks | where: "type", "contributed" %}
{% assign posters = site.data.talks | where: "type", "poster" %}

{% if invited.size > 0 %}
<div class="section-card" markdown="0">
<h2>Invited talks</h2>
{% for talk in invited %}{% include talk.html talk=talk %}{% endfor %}
</div>
{% endif %}

{% if contributed.size > 0 %}
<div class="section-card" markdown="0">
<h2>Conference and workshop talks</h2>
{% for talk in contributed %}{% include talk.html talk=talk %}{% endfor %}
</div>
{% endif %}

{% if posters.size > 0 %}
<div class="section-card" markdown="0">
<h2>Posters</h2>
{% for talk in posters %}{% include poster.html talk=talk %}{% endfor %}
</div>
{% endif %}
