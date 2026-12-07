Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796651746;
	b=o8q9EHeC1953Lbpk2M3o7bpURtSXJa5wLcp8GEcEr/lRpbaLYwX7MLOEdqG1paU/e9p3
	 eG8Qy2ogL/ZCFzSi8rVzOeRJPlaGO8aZkKriI4ZpwGVhzx3uLjd8oATm4UNZePzwRAEfU
	 7csylxe2c+nZp7LZBJ1DjU3BZOSwc6UE7cniUX+r7csVO4W/VZJJjJoTU/g7ND973hprF
	 hVeSsw2YpWvR6F73W2YQLjRDvEgfPATtJZYYpXIU6sEGQm7RBZwc1cP14NkMmFah+NJIk
	 0BixbpSP9T9M3j27r9fFxqHeNz3A4egF2+uw5W/rVP71aKkksBnoSyNwTDb54pZcICQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796651746;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=gg+61byOmwJ+SjdXGL53bJhIpr0WfHrg0sP5NpwMRXI=;
	b=fUqO0C6QkJW8taJafBaZ6Ry5TuGiCkR96nRkQtrB6gqY33MKxXqUb4OGSiL675FuJrVB
	 BNMEKWSuoxsy63WII+g4Zm/AXjcrwF4lHJGYyxgt9fLjmYHPSseC779b5ap72r5X/bNkJ
	 ooKtq7zwJADWTP0GsrgryogY99RYtvOqFAAnngQL8jkcOtDj1Tsw8uDH//s9lv0V8NXIe
	 6WxHvTZj5CieAAUuPho+d4XhtfUzdp541CqmKT2YEUfDeQ3yuDDooLVJzAkRsVAjtKZZg
	 ZK+VhdXPyDGUrP91xVuTgT3XR1VjDo6KV7eSWQiZzPuLNTrNr949eGi07qB7wVaYVHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNReJNCL;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0A268606A32D
	for <nova-gpu@lists.linux.dev>; Mon,  7 Dec 2026 13:55:45 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=TNReJNCL
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2DE601F00936;
	Mon,  7 Dec 2026 13:55:45 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796651745;
	bh=gg+61byOmwJ+SjdXGL53bJhIpr0WfHrg0sP5NpwMRXI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=TNReJNCLWk5DTTPfGPl55CSaOJRBc7FwGQ4podJpbgbs408Z2lrfPflGv90Ktrr66
	 8Nfoe47zOKMAUoYTtgRsfQAH45AAhwKWUKxr0xBT58OEDNZKaGD8fNu9E2BuYv2MnX
	 j9xLCaQkhy7mqPobRPUuSvxmtiNGQBJTK9SDDFJW2AalwH2tFHDBSTqr9s5uIbSnkw
	 PeM7BAdba2g19P8EeJMJzj/ej+kxzF+0UKsPjTzKEu2UOCVFNLDK7X6STkrWIrPGcS
	 X5REDWyJPUysaIcWJPG/Y0hcGjLVox1H8SYXN/uVCoTzTU4mjZHH8P71z78zs+8d8d
	 zRKFExvbm+HJw==
Message-ID: <sashiko-outbox-254181@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH] gpu: nova-core: gpu: return None for GB10x PCI config
 mirror range
Reply-To: sashiko-reviews@lists.linux.dev
To: "Eliot Courtney" <ecourtney@nvidia.com>, "Danilo Krummrich" <dakr@kernel.org>, "Alice
 Ryhl" <aliceryhl@google.com>, "Alexandre Courbot" <acourbot@nvidia.com>, "David
 Airlie" <airlied@gmail.com>, "Simona Vetter" <simona@ffwll.ch>
Cc: "John Hubbard" <jhubbard@nvidia.com>, "Alistair Popple" <apopple@nvidia.com>, "Timur
 Tabi" <ttabi@nvidia.com>, nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org
In-Reply-To: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
References: <20261207-gb-pci-v1-1-c7b7a8891002@nvidia.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 13:55:44 +0000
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
- [Low] gpu: nova-core: missing Fixes trailer for GB10x PCI config
  mirror fix
--

commit cea97fc4a7d69b2360836376292ab1f87d0f1540
Author: Eliot Courtney <ecourtney@nvidia.com>

> gpu: nova-core: gpu: return None for GB10x PCI config mirror range
>
> GB10x do not use the PCI config mirror range. So, make
> `pci_config_mirror_range()` return `Option<Range<u32>>`, add a `gb100`
> GPU HAL returning `None`, and map that to a 0 base and size.
>
> Signed-off-by: Eliot Courtney <ecourtney@nvidia.com>

[Severity: Low]
This fixes GB10x sending the GH100 PCI config mirror range to GSP-RM.
Should this include:

  Fixes: ee9414e6055b ("gpu: nova-core: Hopper/Blackwell: new location for =
PCI config mirror")

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-gb-pci-v1-=
1-c7b7a8891002@nvidia.com?part=3D1
