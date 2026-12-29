Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798529552;
	b=on3glS7hv1KMfMoUfT3p4WAkTNCg8Vtlzg6i3tLlusxmkyczItUosqp8TTycVqN6iKjE
	 kQkZR4EZj+Bf798qAXLoIlWgh0Zvx7smJOq/wpsAIBSViFC2L9hgdW5o7GRswbuA3vJ/e
	 ty8cNrswsYZSSmTCtItfAjPb6RMxL4k3ZNHvNyQzMF6gwTrly92m0qVNPraTv8cieKK04
	 Q3nXaSzavl+HHZGnCqFMlO0nOqci8JrMz9awGuWOJSVp3j7zgEALuvDm1UN5VsDkoU4De
	 XuN/SlmuxYAp79L9ta1tYnJgiOpy3z2GIqIlGfmKHedrZ1YB872jLu/K4lKqkxXhVJw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798529552;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Received:MIME-Version:Received:In-Reply-To:References:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
	b=rqXPaPdFbw2E6zMkmcXn65dRGiITLCBSY2/6coDOmHdTkUDvX7SgI91WjSEPBWO7iuB9
	 g04B/QzvrKocpJ8NSCIReH6Yew91dsa16mSqpZHWbItWk/r1EZSWnk91kVLccmvZbWEEq
	 5MK4r4AliSlNk4jZMOM284VuxmcyIEVuLvSrzWiGx9TLZPdJ51qxeWp6AouzTqsvbmubu
	 gfNPI+eQS66Sq+XY1RDDsjZ2ZmdAvLrioddst/dWgwO0Ko6qmiyNuhJmeuV/dYucbC6E+
	 AZLFrBdtfTVp8P8zBYZ+VNKNUECJC8syR3YFveRB506hyjcTS97xL71rVjwyXGD7Zbw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpTQy50x;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.217.50
Received: from mail-vs1-f50.google.com (mail-vs1-f50.google.com [209.85.217.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91E1E606A682
	for <nova-gpu@lists.linux.dev>; Tue, 29 Dec 2026 07:32:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91E1E606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IpTQy50x
Received: by mail-vs1-f50.google.com with SMTP id ada2fe7eead31-7dd88740877so3223709137.1
        for <nova-gpu@lists.linux.dev>; Mon, 28 Dec 2026 23:32:32 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798529551; cv=none;
        d=google.com; s=arc-20260327;
        b=Kw0EuWrlKVYXJ+QqogxbESeaNNRtC/VJAshd/tY9ubwgvrBFLkKWWRfOoT9J3fDJlz
         rPa/hAutBjs0IpccM8EoaIi1o7ELbDkW5vQeqYMMj5NCjMm3jbPN6ZlrynjzbjlGGTrh
         6esd2thy+qNQOcl3Rf4LWT69QQJ2acM2z8pGzzbTJ3HEIwdYNaO/eVohAjm5dF2+djap
         9lo/+T0RE6Zl4ovgIx5tWpiVEC7Cof8QJqcD8yyWjtAqfbb/eHc6LzsAkdtPQXiTZIwe
         ezaQiDnni6iccnd9+fWTuOEDQKPvg2baAOu5wI1z9nEVKM9PDvaA13izdlRHQfvZkRn/
         h1Wg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:references:in-reply-to
         :mime-version:dkim-signature;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        fh=jyZxGqdwzTNCu/izWxy2xDQDL5jMZSmRzIMcsY/+Gtk=;
        b=G+E+yEOVmNEXkUDd/uu0bRoj76FrME0OwjHZ24daHh5YYNJ4ZkIwuw6Pue2qaA486z
         9e4nGtyvO9JQKGa8n1nxGeeWANt5iGTslHBek+HHzuGN0qRcKGI4qMYZKMyNPQA1l526
         VigeQWHagIrOLwJJLU1+P1k604lkGFPDmds0sk2zzu8W9HpkK7B/AyiBPp3jAJ5Ltw+Q
         VyORexyAzuT3AMh1ySnHJ8dkRvHFVYPJZadhrid8tfTnSWa+DL+Rt+y2Mx+ApjgfCc9x
         Uy1k0s1Bd22LV2Ps0SszNl7QpiNrDfEgvqaxYhNvqLCf6QGsYmox2sLEDcufpabZoZzW
         Zhqg==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798529551; x=1799134351; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        b=IpTQy50xCsJAmELaqg0s0jC+2EC7Kibyv3nzcRML1aIGLXrsF/8JctbCRetd/BHyVO
         47lgm0pEJmDNoDZdbLn9AKjOReodkV7kajj3Nm+dES0fujwTEr91wNQxZZT2UPw/DAxC
         sX9Q0u3a17f5mZ22BVXpA+GL2XO4RJSb9jWRvfJZBUPQFdL/GZxp/yzoVU3w6Ve2L3Ap
         PVMakO7zBRq4AySfMaiCt5gc0jnAgAqJmfdHsP6INESAQ3RWfId8q+w6Ch3odOyHbt41
         nB/g2GjlfMTZlHrrk1hd1fVf98LHtytMS/CnNLNJmv19zw/I8CIkYqUe/1fPH7T0YQh5
         J4qA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798529551; x=1799134351;
        h=content-type:cc:to:subject:message-id:date:from:references
         :in-reply-to:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=DN1TmDE+OpYnImNmlmO88Z/x7ZkzhnI1aFHlp25XpUI=;
        b=xSbzCrCDDFugX3vZ3oor/fhPPWHw3wUt6VCuti9YQMqqmw9Bi7rkLZCg5koZuwSfLf
         3j2/THOMjH7wYoOd/oJFlb9Skb9MdjPce/GuGL4JPFvsDu/NoTTmdtrADop6HljgyhfL
         tmxO/LRlT44Lc4UV0VcPmukCgXZHvx370WZgcFdxZ4x0D1TijiaDpn0RQNOwBMcyxFig
         QwoxMnnYjX+C6MnAqAC4jkE3n6aYS1bwELBMcOjTkwbs/R0Iv7ByAHpSoh5Cw7y5Jzzh
         +IRQ2FURVHbyGOEyx2vPJWwyoHdBCp1Dh33OG/ANU78NSHrzg+wwurJuPNXU51VbCnAh
         HvTA==
X-Forwarded-Encrypted: i=1; AL+hErEINFxWDfhj1KBGqCyMTHTAtC0JCvfRi9hXNe1+nzG0xelLnFm32aJA8zp1kGiuLOYDJ15ZIi6zTw==@lists.linux.dev
X-Gm-Message-State: AB4q+uGYsDMkAnI9W4EF3LJRexLKrEPoK6ebT7Fb0w4OKASPU/MXZJyZ
	IHFI6AfpqrCOyJEU7IDvRzRGmrGDLNvyvrwDOMH1nH4EXgGtrQNiJnui8H1v3K6NlNJsCWtqMmj
	LsnBo8MrZjy0ZeT46W79906UT79yYIR0=
X-Gm-Gg: AZFdTZdcDkIbrk1nmJzAbzEi/hjGHhkYkomqzUMSz7idgrmCtF4fpPSJFbiPV9cPGZO
	GqeE/3UpljC1b0NYclrBFI1AE56rXxSBejai/n6BXpYQI0xLKbhzce+D1ZovEO5xaJDJsKuTmRe
	/pRGYv8TaBpCQfddpnksJW41G6RBsQzdN2oArQ3tLwfroh3mm+1TayF86qe5+ynJC+T7A8beE3u
	7D5lSM8Ecv0DZTyW467rhyQ1uaeKjxN4VPYhB5BY0rwZnH1gFrli/j4GB9A1Nj+pICB1SrpqdQR
	eOygcOxN8l2Tx3Kdeds2uUfwutsYrG/PY/Ki7Nz3r+4IaB2jt8UaLWpUbDxuYYa337YHn6jf8dE
	4nHGDMDPqw29CiwdSmJPKgQktHXL8RayRiAQduG/dPJcUAuYCRSV0vY1KDyw1NNXtkOIrEk3sw0
	XUczOlqfSeC35tzRK8jaTqrnpK+i+gFAkm+N86g0RzoVi+hpFL1GmCmAQt1i0pO1emosZJRSIbr
	3a5DEALwCuoLvZ69vHgSKuf9A==
X-Received: by 2002:a05:6102:449b:b0:7db:867a:ef76 with SMTP id
 ada2fe7eead31-7ddc00a5dd0mr7414584137.24.1798529551389; Mon, 28 Dec 2026
 23:32:31 -0800 (PST)
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 07:32:30 +0000
Received: from 77377267392 named unknown by gmailapi.google.com with HTTPREST;
 Tue, 29 Dec 2026 02:32:21 -0500
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Received: from 77377267392	named unknown	by gmailapi.google.com	with HTTPREST;
 Mon, 28 Dec 2026 23:32:13 -0800
In-Reply-To: <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
References: <20261218-perf-nova-pt-prepare-v1-1-9802a38b1cc1@gmail.com> <DNRBZCQDDPDP.8TZW3D0LM7IP@nvidia.com>
From: Peder Bergan <peder.bergan@gmail.com>
Date: Tue, 29 Dec 2026 07:32:30 +0000
X-Gm-Features: Aa3M54pifI5FHLxsJR-faGIOsO7yzX6qalcg011_B3Zo-hYOD3NIR4NMOtVkuLU
Message-ID: <CAKHwh-E4HXPhHY_DqcXOYgfNn4b06G1E6tTbDXyqHW6rAwm4tA@mail.gmail.com>
Subject: Re: [PATCH] gpu: nova-core: mm: prepare one path per leaf page table
To: Alexandre Courbot <acourbot@nvidia.com>, Eliot Courtney <ecourtney@nvidia.com>
Cc: Danilo Krummrich <dakr@kernel.org>, Alice Ryhl <aliceryhl@google.com>, 
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>, Gary Guo <gary@garyguo.net>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	rust-for-linux@vger.kernel.org, linux-kernel@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Thanks, Alexandre. I tried your suggestion in a local v2.

MmuConfig::leaf_tables() yields a LeafTable and the range of PTE
indices covered in that table. The preparation helper takes a
LeafTable, so passing a Vfn is now a type error.

install_mappings() and invalidate_ptes() use the same iterator.
They walk the directories once per leaf and write the covered PTEs
without reading them first.

I checked both MMU layouts with a mock walker, including ranges
that cross a leaf boundary.

Eliot, should I post v2 against drm-rust-next, or is there an MM
branch or series I should rebase onto first?

Thanks,
Peder
