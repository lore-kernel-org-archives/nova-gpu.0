Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358558;
	b=HYgx8M+P1XlnHRzGyzmqtiJyONbPoHGMha982x1pQINTZSlsO9w0F8yYh4P6mltKwMWO
	 yicR5RJnf76FCJfMATz7yYyVKWO8LbffYTecUvCYQ0hGh1DIsJYWancLEcl7jmFrhw21p
	 T2Hd6Kzm9BUkDMfmrzevjuBTEIx79K4pADGL5fjA7k2PKIQ23AB00xngaD2Ii+R8wiCRo
	 b2NJbni+n/k0Z2GrBrDVmIvDn/tKsG1aTcpTsJBRGZA3e+/IZSV0q82ORjKkVhjmp+KOw
	 b0f0i1mHXdLoeghSn3pNobESZkCpVcosu6I/gdeUdgrvx8fmlz1hdUjGNRdzrbaGIEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358558;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=+3MGdrCbJoGxz/3nYctQhx5G4An3rPZ5L8c6eezaPQg=;
	b=jsnscuL7Hp0LtOMf0huU0rsXOMKiCFcG+D3HSVpZO4oy5R0DVLenhP4LqvowhSFFXmqQ
	 8qVfyrZWgPiAUEvJldY9lXmmqEDClkK+AIUN9IrYwVvOD05GEWqxEGXfyLUn9XJyXkbL1
	 GF6uYzVAHWREg0IWe3xb8p8Oe68z5WrfyWBdD4ZRDEMClDBawAjoybTnLLbNHNNMijzmE
	 Jmd9kNFEmzy9Il722NaBu0EdhqfZQ1s0cRCCV6LpiL/TCR4oiLHd+UK5W13JGyX+SW7C9
	 sGiQD1DT/GKDvwvDIAjzva18sTQnvjHFn551F0vcf1ttH0vX7Bj8cQ2NR96ijEL8mSQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw3Q4OqB;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE52E606A32C
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 04:29:17 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Sw3Q4OqB
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 11DD01F000C2;
	Fri,  4 Dec 2026 04:29:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358557;
	bh=+3MGdrCbJoGxz/3nYctQhx5G4An3rPZ5L8c6eezaPQg=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Sw3Q4OqBzuV1Y0luPsWLXDZauG2uA7WzUJklIrmFlVpxIaxCOSzJ7ZP1MYUa/Vy/8
	 U9588zidscTPdJ7hdoBjQQLG36IMdjiQ6WaaX41ZWjJeoutgXwtA4VULXzdKAml3b2
	 30kOsJ1uRN7RjMaEt7xls+j0C5HpKUyT26GjUSQWK8iU9C+cLhFlt5Mh3zjauj6pxO
	 v4i/2XcwfklLJQCVZj4BG6hgETSDcqxT+t/RqBw8zo5UtAE2URx4ViYW2quFIdLmDx
	 I3KhrO6Xe/Km6Qgz/5oBCjHDGwwIKCgr2cXgnQcQmz6/VP3+GZtGC+wPFLE9g60Ol5
	 h0af2QpQj3UZg==
Message-ID: <sashiko-outbox-249089@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 4/5] gpu: nova-core: gsp: cmdq: consume elements of
 unknown NVDM type
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-4-17164ae87e31@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 04:29:16 +0000
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] nova-core: missing Fixes trailer referencing commit 3662e69cb0da
--

commit 721b27f79b9d3a1c4be62e37849784c6f0c7761f
Author: Alexandre Courbot <acourbot@nvidia.com>

> gpu: nova-core: gsp: cmdq: consume elements of unknown NVDM type
>
> An element whose framing is valid but whose NVDM type is neither RPC nor
> GMC currently fails the receive with EIO and stays at the head of the
> queue, which stalls it for good.
>
> Its length is known, so log it and move past it instead, as OpenRM does.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

[Severity: Low]
This fixes a queue stall on unsupported NVDM types introduced when
switching to the r000 GSP firmware.  Should this include:

  Fixes: 3662e69cb0da ("gpu: nova-core: switch to the r000 GSP firmware")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-r000-follo=
wups-v1-0-17164ae87e31@nvidia.com?part=3D4
