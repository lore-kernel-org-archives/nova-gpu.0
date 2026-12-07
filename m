Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796605646;
	b=bpdD2XU00AVfb1c0P8x4uGyEcd1hTBQKyubufaX0Z7EaeoSm9OoPr5d5iF8TKbFfmctP
	 UI2XRhCxl9Z+AsxFuDtD4TyJQv+PX+228MaLah/gpPd5XvWMFFKe+O7GqgFFY/8aIull7
	 K012sTdpzC+bR2Iiqm5Q6WOo/SI7kkPC98eJSAzKkCCEKbfJINjsg/2ealjs8ucN96AGY
	 eaMOqQUrsL1kVGnyxIsXw/LXZgj9JTEsNlP6DtcumDIfEFXVt37Qbvriscd44q6OUXcsY
	 eDB/CHPgFKs8tjrsdexcwwAzFuLTdt8FZyBPvMIVTGgBlVZpWan7tGYAsG3r+i8/pXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796605646;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=2RUMuPV8Wr2xb3G8+CWk2ItNTYJCV7w31wbJTLrxo1s=;
	b=OiskGmXVq2GqkJJudQosrjH7kNkAf650Ngm3u1biNn/tSNSrSnRBjSwcdxxyf4rHOawZ
	 9DX0ESnE0+nHPT979sxm/xEXIu7nrJTB/S7H/m3LC3VnpU05bjoeX0ONHsMgVhkWX+lGt
	 9EVk2YvrlZh7kmjUkf0AhW4F2z98GiU5nz5AmdISPWUKTWQqjQy3Mj8yGUrfuLkhtARO+
	 pBaD3ys1GSgKYGQ67ILJy0PcQ6NWDQXy6l9bLKsPVvte01Nnn8+B5rlaP13urehPY37p+
	 /uchXhdMZ2GFanQP02ppR8EpsUlCbphvhY4JBGW1ZcBAldNfFjD0+9rfoq2tt/cIDjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1ppA8O;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F11F8606A31F
	for <nova-gpu@lists.linux.dev>; Mon,  7 Dec 2026 01:07:25 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=WF1ppA8O
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 44A751F00936;
	Mon,  7 Dec 2026 01:07:25 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796605645;
	bh=2RUMuPV8Wr2xb3G8+CWk2ItNTYJCV7w31wbJTLrxo1s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=WF1ppA8OBYz/cqhw4JK7UVB+K1qtq88l5OCmdIZLFGqMUXWCbIwPz0F08nRZV0KTZ
	 xiwaIi09o/2OFnfK6szwbJYCVpF1XXYqUnGO9FHDKblxIUU8DEFAZe4zEPtzkkmKu5
	 aQN3PMLFfs6RrS1wEObmRASh7jUqzB3vTQvNXPX3TaWo7QSnJszsE8YUHiHDpkH+jV
	 AHQzJJlGCAPgDInEJB/TdxNZerZKzIERVUgdqCEskEL5t7VQHveVine5RrYhGIiW7z
	 OaSovLqgd88+4a0pxUvzqYbc9glTC+Smd0NfhHzfhynj7sLZnaUu//BBf86g+ez8CZ
	 f9ztIn8SQoenQ==
Message-ID: <sashiko-outbox-253078@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
Reply-To: sashiko-reviews@lists.linux.dev
To: "Dave Airlie" <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>, "Danilo
 Krummrich" <dakr@kernel.org>, "Alexandre Courbot" <acourbot@nvidia.com>
Cc: dri-devel@lists.freedesktop.org, nova-gpu@lists.linux.dev
In-Reply-To: <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Mon, 07 Dec 2026 01:07:24 +0000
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
- [Medium] nova-core: nova-core.bind_gsp=3D1 alone does not override
  nouveau
--

commit 9122ad4a63db7a762a36d36bfa1698a9d4933125
Author: Dave Airlie <airlied@redhat.com>

nova-core: only bind to GPUs when explicitly requested

This commit adds a bind_gsp module parameter to nova-core so that probe()
returns -ENODEV by default when nouveau is built with
CONFIG_DRM_NOUVEAU_BIND_GSP enabled.

> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/n=
ova_core.rs
> index 84f7778445926..f5481112d49e3 100644
> --- a/drivers/gpu/nova-core/nova_core.rs
> +++ b/drivers/gpu/nova-core/nova_core.rs

[ ... ]

> @@ -97,6 +115,10 @@ fn init(module: &'static kernel::ThisModule) -> impl =
PinInit<Self, Error> {
>              default: false,
>              description: "Keep the GSP-RM log buffers in debugfs after t=
heir GPU is unbound",
>          },
> +        bind_gsp: bool {
> +            default: !cfg!(CONFIG_DRM_NOUVEAU) || !cfg!(CONFIG_DRM_NOUVE=
AU_BIND_GSP),
> +            description: "Bind to GSP-capable GPUs, making nova-core the=
 default NVIDIA driver",
> +        },
>      },
>  }

[Severity: Medium]
Does passing nova-core.bind_gsp=3D1 actually make nova-core the default NVI=
DIA
driver?

In drivers/gpu/drm/nouveau/nouveau_drm.c, nouveau_bind_gsp depends only on
compile-time Kconfig options and does not inspect nova-core.bind_gsp.  With
both drivers built and CONFIG_DRM_NOUVEAU_BIND_GSP=3Dy, booting with
nova-core.bind_gsp=3D1 alone leaves both drivers trying to bind to GSP GPUs.

When both drivers are built-in, drivers/gpu/Makefile links drm/ before
nova-core.o, so nouveau registers first and claims the GPU while nova-core
never binds.  When both are built as modules, they race during PCI
autoloading.

Switching drivers at boot requires setting both parameters (nouveau.bind_gs=
p=3D0
nova-core.bind_gsp=3D1); the bind_gsp parameter description and the commit
message should reflect that bind_gsp only controls nova-core's own binding
and does not disable nouveau.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261207-nova-nouve=
au-gsp-v5-0-44e7c28a72a5@redhat.com?part=3D3
