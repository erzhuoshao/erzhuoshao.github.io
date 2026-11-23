---
title: "Home"
layout: homelay
permalink: /
---

<h1 class="home-hero">{{ site.name }}</h1>
<p class="home-hero-sub">Ph.D. candidate in Industrial Engineering and Management Sciences, {{ site.institution }}</p>

<div class="chip-container" markdown="0">
<span class="chip">Science of Science</span>
<span class="chip">AI Scientists</span>
<span class="chip">Human–AI Collaboration</span>
<span class="chip">Computational Social Science</span>
</div>

I am a fifth-year Ph.D. candidate at Northwestern University, at the [Kellogg Center for Science of Science and Innovation](https://www.kellogg.northwestern.edu/academics-research/science-of-science/), advised by [Dashun Wang](https://www.dashunwang.com/).

My research is in the science of science and AI scientists. I develop AI systems for scientific research, including SciSciGPT and Bolero.

<div class="callout callout-cover" markdown="0">
<a class="callout-cover-img" href="https://www.nature.com/natcomputsci/volumes/6/issues/3"><img src="{{ '/images/research/sciscigpt-cover.webp' | relative_url }}" alt="Cover of Nature Computational Science, March 2026: Human–AI collaboration in the science of science" width="900" height="1203" loading="lazy"></a>
<div>
<div class="callout-title">{% include icon.html name="award" class="callout-icon" %}<span>Cover of <em>Nature Computational Science</em>, March 2026</span></div>
<p>SciSciGPT, an AI research assistant for the science of science, is featured on the cover of the March 2026 issue. In this paper, we use the science of science as a testbed to explore the potential of research tools powered by large language models, and show through case studies how SciSciGPT streamlines a wide range of empirical and analytical research tasks.</p>
<p class="callout-more"><a href="{{ '/research' | relative_url }}">All papers &rarr;</a></p>
</div>
</div>

{% capture selected %}{% bibliography --query @*[selected=true] %}{% endcapture %}
{% if selected contains "pub-entry" %}
## Selected publications

<div class="section-card selected-pubs" markdown="0">
{{ selected }}
<p style="margin: var(--space-4) 0 0;"><a href="{{ '/publications' | relative_url }}">All publications &rarr;</a></p>
</div>
{% endif %}

## About me

I received a B.Eng. and an M.S. in Electronic Engineering from Tsinghua University and an M.S.E. in Biomedical Engineering from Johns Hopkins University. My earlier work was in machine learning, on human mobility and recommender systems. In 2026 I was a visiting scholar at the University of Copenhagen.
