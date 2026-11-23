---
title: "About"
layout: page
permalink: /about/
---

# About

<div class="section-card">
<div class="pi-card">
<img src="{{ site.photo | prepend: '/images/' | relative_url }}" class="pi-photo" alt="{{ site.name }}" width="160" height="160">
<div>
<h2 class="pi-name">{{ site.name }}</h2>
<p style="font-style: italic; color: var(--text-secondary);">Ph.D. candidate in Industrial Engineering and Management Sciences, {{ site.institution }}</p>
<div class="pi-links">
{% if site.email %}<a href="mailto:{{ site.email }}" class="icon-link" title="Email" aria-label="Email">{% include icon.html name="envelope" %}</a>{% endif %}
{% if site.links.cv and site.links.cv != "" %}<a href="{{ site.links.cv | prepend: '/' | relative_url }}" class="icon-link" title="CV" aria-label="CV">{% include icon.html name="cv" %}</a>{% endif %}
{% if site.links.google_scholar and site.links.google_scholar != "" %}<a href="{{ site.links.google_scholar }}" class="icon-link" title="Google Scholar" aria-label="Google Scholar">{% include icon.html name="google-scholar" %}</a>{% endif %}
{% if site.links.github and site.links.github != "" %}<a href="{{ site.links.github }}" class="icon-link" title="GitHub" aria-label="GitHub">{% include icon.html name="github" %}</a>{% endif %}
</div>
<p style="margin-top: var(--space-4);">I am a fifth-year Ph.D. candidate at Northwestern University, at the <a href="https://www.kellogg.northwestern.edu/academics-research/science-of-science/">Kellogg Center for Science of Science and Innovation</a>, advised by <a href="https://www.dashunwang.com/">Dashun Wang</a>. My research is in the science of science and AI scientists.</p>
<p><a href="mailto:{{ site.email }}">{{ site.email }}</a>{% if site.links.cv and site.links.cv != "" %} &middot; <a href="{{ site.links.cv | prepend: '/' | relative_url }}">Curriculum vitae (PDF)</a>{% endif %}</p>
</div>
</div>
</div>

<div class="section-card">
<h3>Education</h3>
<ul>
{% for education in site.data.pi[0].education %}
<li>{{ education | replace: " - "," &#8211; " }}</li>
{% endfor %}
</ul>
<p style="margin-bottom: 0;">Dissertation committee: Dashun Wang, Noshir Contractor, Manling Li, Iyad Rahwan.</p>
</div>

<div class="section-card">
<h3>Visiting positions</h3>
<ul style="margin-bottom: 0;">
<li>(Aug &#8211; Sep 2026) Visiting scholar, University of Copenhagen</li>
</ul>
</div>

{% if site.data.press %}
<div class="section-card">
<h3>In the press</h3>
<ul style="margin-bottom: 0;">
{% for item in site.data.press %}
<li><i>{{ item.outlet }}</i>: <a href="{{ item.url }}">{{ item.title }}</a></li>
{% endfor %}
</ul>
</div>
{% endif %}
