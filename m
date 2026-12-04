Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796358190;
	b=NoEzI2E23qM5QLJC1B8DluzeSwTVSSI44YpzYieoMQ8raCeWYfl8OU5bYHga9AlFKsce
	 BSkYtVO5kMWoId0BYxF0/sa2Wynkjrc/ZBXZh9RzuRz+QnOrI4RitJkc+ho0bAn9EBKMk
	 gm8+lKWOYXWzfr3sCXxYkJNF+OwT8ymbv062KrwBLFOG+BHOF4XJq8EUSJwny5W8XDyP1
	 HKHCEDzE7H6BvkPRrrDdXefAEv71q7TtjzMA9ZFQrSO/HvkRC64yM7hR/vIszOgDQr+HE
	 MboA9ckth0sVIh6A1YXuERfeDAx5O9IMURfhq+BMmfA0g6NcbO4+tLtb1Qhi4nurRQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796358190;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=ACemdL9lbzXS58OkrGW3zN9qprAOnoz3Rv3mvZ3qXYU=;
	b=5QEmVynP8mrOWQttS37GstLSinwfEKhG1KlenT87fqWU2CbfY7odLT06nhoP4wZJgj2F
	 gfeadrJ6wXeUIWNGa+j7NHlckuKsH+/n9MygEAd1SM9cq92U53CxbkIYjvVDuAyZQzDFs
	 FPGWlbJCFDa03ypa26pVZYJIwcOHPIDGDgIr4rg7KIGhJspBEc22N6BaU6KKpZGKyKXDp
	 O2kGzz10+Y83SPh5g8mh4PV5rT5svXubvmBDdJ2V7ChA6LxL830UU7XLCWtm7nBzVK+0U
	 OpXtn3MJnRiR0/za6Ko10YJQOBh8701nPlJ34vg3W9y8WHnT9QQI8mdmZv067mzq82A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2QTWxs4;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2DD1E606A322
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 04:23:09 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=H2QTWxs4
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 203BD1F000C2;
	Fri,  4 Dec 2026 04:23:09 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796358189;
	bh=ACemdL9lbzXS58OkrGW3zN9qprAOnoz3Rv3mvZ3qXYU=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=H2QTWxs4ME6DFaEl3J/zjGHgTr9XyFBoylcc79gygJELgKnFTviBHETy+g7QEoEQM
	 /vmyKkNMidj8KxTH9M/1IEsh1opK3nfMC6Ew9fZxXXXSlmUN6nJbYs0bcRA+AtGeDP
	 ArV7EEt2fJGLXl60DHrYIe4wysHoGaCjTcLweP7Qi6/ZX3tICzc/26XW8civepgC1J
	 ul88PPGFUr2VXLclhGABeJVag5eEh+c6Ti3AzDKzYcZR4qHPqP2Ne9dF/bYCcNH1IO
	 ElP55ek7ypOqGVx94aL9hpV74USO5kJ56YVW2go7Pk5MlWNsm2PIv7Kr6o/k+tUz8P
	 3iq/i9vnGWD1Q==
Message-ID: <sashiko-outbox-249082@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 5/5] gpu: nova-core: gsp: boot: ignore events that are
 not load-and-execute
Reply-To: sashiko-reviews@lists.linux.dev
To: "Alexandre Courbot" <acourbot@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "David Airlie" <airlied@gmail.com>, "Simona
 Vetter" <simona@ffwll.ch>, "Benno Lossin" <lossin@kernel.org>, "Gary Guo" <gary@garyguo.net>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, "Eliot Courtney" <ecourtney@nvidia.com>, "Zhi
 Wang" <zhiw@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, ojeda@kernel.org
In-Reply-To: <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
References: <20261204-r000-followups-v1-0-17164ae87e31@nvidia.com>
 <20261204-r000-followups-v1-5-17164ae87e31@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Fri, 04 Dec 2026 04:23:08 +0000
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
- [Low] gpu: nova-core: missing Fixes trailer on Gsp::boot() bug fix
--

commit 98207279cdc5bb547610d262a73eeb91a465b0f1
Author: Alexandre Courbot <acourbot@nvidia.com>

> gpu: nova-core: gsp: boot: ignore events that are not load-and-execute
>
> Every GMC event received while waiting for the GSP_INIT reply currently
> goes to the load-and-execute dispatcher, which rejects anything else
> with EINVAL. An unrelated event thus fails the boot, where OpenRM
> carries on.
>
> Rename the dispatcher to try_handle_load_exec_event() and return None on
> unrelated events so boot() logs and ignores them instead. A failing
> load-and-execute handler remains fatal, as it leaves the GSP halted.
>
> Signed-off-by: Alexandre Courbot <acourbot@nvidia.com>

[Severity: Low]
This fixes a boot failure introduced when Gsp::boot() was wired to pass
all GMC events during GSP_INIT to handle_load_exec_event().  Should this
include:

  Fixes: 3662e69cb0da ("gpu: nova-core: switch to the r000 GSP firmware")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261204-r000-follo=
wups-v1-0-17164ae87e31@nvidia.com?part=3D5
