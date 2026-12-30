---
layout: default
title: About
---
<header class="page-header">
  <h1 class="page-title">About</h1>
</header>

<p>
The mission of the Alliance of Civic Technologists (ACT) is to enable volunteer civic technology communities across the United States and provide them with resources and a network of peers.
</p>
<p>
ACT is a solidarity network that connects volunteer civic technology efforts in local communities by supporting digital service projects and educating stakeholders on technology issues in the public space.
</p>

<h2 id="governance">Governance</h2>

{% include governance-tiles.html %}

<h2 id="organizations">Member Organizations</h2>

<a class="action-tile member-tile" href="{{ "/members" | relative_url }}">
  <span class="action-art"><img src="{{ "/assets/images/art/us-mini.svg" | relative_url }}" alt=""></span>
  <span class="action-title">Meet our {{ site.data.members | size }} member organizations</span>
  <span class="action-text">Find a local civic tech group on the map</span>
</a>

<h2>Board of Directors</h2>

{% include board-table.html directors=site.data.board.directors %}

<h2>Officers and Staff</h2>

{% include officers-table.html officers=site.data.board.officers %}

<!-- TODO
<h2>Member Organizations</h2>

{% include item-list.html items=site.data.organizations %}

<h2>Leadership</h2>

{% include item-list.html items=site.data.leaders %}
-->
