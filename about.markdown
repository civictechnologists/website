---
layout: default
title: About
---
<header class="page-header">
  <h1 class="page-title">About</h1>
</header>

<p>
The mission of the Alliance of Civic Technologists is to support, grow, and enable a network of local volunteer civic technology organizations to enable more effective and equitable delivery of government and public services to the people who rely on them and to ensure the government utilizes technology in ways that advance and protect human and civil rights.
</p>
<p>
The Alliance of Civic Technology (ACT) is a solidarity network that connect volunteer civic technology efforts in their local communities through supporting digital service projects and educating stakeholders on technology issues in the public space.
</p>

<h2 id="organizations">Member Organizations</h2>

{% include members-list.html members=site.data.members map_link=true %}

<h2>Staff and Board</h2>

<h3>Board of Directors</h3>

{% include board-table.html directors=site.data.board.directors %}

<h3>Officers and Staff</h3>

<ul>
{% for person in site.data.board.officers %}
  <li>{{ person.name }} ({{ person.role }})</li>
{% endfor %}
</ul>

<h2>Organizing Documents</h2>

* [Bylaws]({{ "/bylaws" | relative_url }})
* [Governing documents]({{ "/governance" | relative_url }}#documents), including the Articles of Incorporation, Mission and Values Statement and Code of Conduct
* [Membership documents]({{ "/governance" | relative_url }}#membership)
* [Resolutions]({{ "/governance" | relative_url }}#resolutions)

<!-- TODO
<h2>Member Organizations</h2>

{% include item-list.html items=site.data.organizations %}

<h2>Leadership</h2>

{% include item-list.html items=site.data.leaders %}
-->
