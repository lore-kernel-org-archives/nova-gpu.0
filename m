Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796654306;
	b=bI09/rDT0vjCkXk3rUzSSmPqUZrUMn+48Ou7npSUeUA1O5fOH5dsCLpyOjvvL6PHPFPO
	 uKSDo2defezBmTCKHEFroN3+sABNaPkGTr0mlJkq+nnMft/21GELfIq3o0xg7HWAkYpTK
	 JmrPf6wpVUlojkN5E87LtDch1eByHDdgfuk15iouXNleXnJHaSGPrmyXMZmNYsyYp9R5u
	 FS5tEtwalDPyakmhCb2jiPxpbdosG35xbLSUHb4SLKDTvMcXzuTjO7LH73UjM8P23eeDd
	 Wnw5SLy07XUH58bC/gnskQNEAupV27y95CWwQO8QuDbmk9EiVNXIUcaxMm+/M6ChNXg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654306;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Subject:Cc:To:From:References:
	 In-Reply-To;
	bh=Hn/q3fKozSeB4vhfD/ULtMDGLpELrtRGCghlh/QcNm4=;
	b=xW1JQQjRNe2kegkqEUBPa41g/l/hvNzgy17qAmHecykCUuZtXavZOuLzwBWnEX+rWzci
	 BOFRqhqGEDtY65jnZ4LF8ELNogRB8bIqo5S0jSfx/HOh0K6KV2w0w5a3noqrANZjRfrw6
	 FhF1VtKvrhR0ImQ4Oml9xG64L7wI/JLNakMzhRdC3QrlXiEiBRLw03c945d4hfJC+WLC/
	 My1ddzIrI+GoJfe79/X5706RmRZCXIFtUo9Him7AyLW/MYiFSVjfsmgPl7SYO3fmtUGYC
	 x++L5NgMzgJaRT+jXuvU8yURANylEhsrs+ccFpH/jAnPd8Dg856+ouYbLT6Gy+jHGbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxOirwuv;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6307F606A32D
	for <nova-gpu@lists.linux.dev>; Mon,  7 Dec 2026 14:38:26 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gxOirwuv
Received: by smtp.kernel.org (Postfix) with ESMTPSA id BE07A1F00A15;
	Mon,  7 Dec 2026 14:38:24 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796654306;
	bh=Hn/q3fKozSeB4vhfD/ULtMDGLpELrtRGCghlh/QcNm4=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To;
	b=gxOirwuvHXUsA1X4de2Vnxk/W+Lat5gF6Z/kJj2v99GnZ702Aiyyqy0v6V9Bf7KPc
	 lL7KMR5cu3LzSBjkIHyuI1xqpEGSwjWL+uelFZXOnMpSLKdUz/izQHX/JmzKgtV5wW
	 IAXLer+8Dh0KyxMYvPdiIrENee2IfchFb04Dp4sbsPXcc7ZUfhvfasE847cukwlrAs
	 QWB3l+EqezZKDAJLGvu/m+A19LCrj0EzrpfucqK10w9pAR80zXSwE1L4LjzIbmw7Iq
	 MCHGTXIleQkrCPzupy00JmZ8ITc1tllX9DJK6gEyouOCl9BS8ZsmEhYl3lgQYcqEe2
	 hb90K7zyE3EIw==
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Mon, 07 Dec 2026 15:38:23 +0100
Message-Id: <DNEKSOK3PYZ4.CA4J2RBOITGL@kernel.org>
Subject: Re: [PATCH v5 3/3] nova-core: only bind to GPUs when explicitly
 requested
Cc: <airlied@redhat.com>, "Lyude Paul" <lyude@redhat.com>, "Alexandre
 Courbot" <acourbot@nvidia.com>, <dri-devel@lists.freedesktop.org>,
 <nouveau@lists.freedesktop.org>, <nova-gpu@lists.linux.dev>
To: "John Hubbard" <jhubbard@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
References: <20261207-nova-nouveau-gsp-v5-0-44e7c28a72a5@redhat.com>
 <20261207-nova-nouveau-gsp-v5-3-44e7c28a72a5@redhat.com>
 <286ba5e4-6358-44b6-92a7-63f08bbf8184@nvidia.com>
In-Reply-To: <286ba5e4-6358-44b6-92a7-63f08bbf8184@nvidia.com>

On Mon Dec 7, 2026 at 6:48 AM CET, John Hubbard wrote:
> Can we please go back to the old days (v4 of this series, to be exact),
> and let NOVA_CORE_BIND_GSP default to "n", with "depends on NOVA_CORE &&
> DRM_NOUVEAU" and the nova-core default set to:

As mentioned in v4, I don't have a strong preference between the two; both =
have
advantages and disadvantages.

For instance, consider that eventually nova-core / nova-drm will be the def=
ault
driver and then DRM_NOUVEAU_BIND_GSP becomes default 'n'.

I think it might even be cleaner this way around, as nova-core won't have a=
n odd
Kconfig bind switch. Of course we could also change the whole Kconfig optio=
n
once Nova becomes the default, but I'd avoid that since it could be confusi=
ng.

The fact that making nova-core take precedence requires setting
DRM_NOUVEAU_BIND_GSP=3Dn intermediately seems like a minor inconvenience, w=
hich is
also only present if DRM_NOUVEAU is enabled in the first place.

> Also, the commit message (and the bind_gsp parameter description) say
> that nova-core.bind_gsp=3D1 alone switches the driver, but we actually
> have to set two boot args, right?
>
>      nouveau.bind_gsp=3D0 nova-core.bind_gsp=3D1

Yes, and I'd love this to be a single switch as well, but that's actually n=
ot
straightforward (and it is the same in v4).

A single module parameter needs an owner accessible to both drivers. Puttin=
g it
in either driver would introduce a dependency between them; otherwise, it n=
eeds
to live in shared code.

nova-core deliberately does not depend on DRM, so putting it there is not a=
n
option. I don't see an obvious existing common component that should own th=
is
policy.

- Danilo
