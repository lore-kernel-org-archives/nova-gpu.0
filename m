Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797292693;
	b=AkmMMxsSnA511lYP2TBSZtDvP4c5DNWiDoq6Q85JBFZlu/7b8mYDhrhG8/C8nRk4xBfv
	 pCkHXp8yqBSStOGBSVDlZkZso/h4z+fjVoKJHNlfU1iY1oCnIAfwpOmYVIugo5rm0Ngmb
	 xEXJD1tzzxWja+UBlpbXYydXO+sgy3fY5S8au00oddhb6Z/zFjNH1L3jAKyphxRW+LOEE
	 Rf3Fp7O4JrAD1XizwAT5gK3aNyyvA9ksE9TB9TYwNTxlZcFF5MdmZoW0DS7K4HqZFpd0e
	 eNx1pEu0PqJ0Ypf3A058McdoYtuEsH/KAHD2uaQ50FvzTXPjr6JDR8UU7An65Xss9aw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797292693;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:Cc:To:From:Subject:References:
	 In-Reply-To;
	bh=Uqh4wfedg8R5IuCIfRWR+Ik9kgIAHMeyKjbOf2Vm+js=;
	b=YZ5Lf8qacDZbvBFshn2xGrkPhEgYHHOqv7jTjipSsMD6FFreSBpx5gif3Hdpks4GmFEc
	 78j47idt0JnU0Yd5bkKelKYhDlXTARFOP+l2tR9epQ/pnfWs1t8+Tk8jC3qHvQA+Fg6xh
	 wO7dsUn1eBS7TgvFY9og+lEX8ZPnPuBL5Ra3HfTpWtjUtOknrt5NE5Ncxxi5aZr+dW8Wa
	 ksady7DD8cm9lwVDgfmf2flpY1FD/m+LwL9bkJK6e+9knoxl1kYNlKtSKppDsa6EulCeF
	 5NkQ54gnlzCMVREf1gtteHMxhh5YyvEDFsaLpuKb+h1MeubEiGxG1grsz2FDk7OTaTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNawSz0b;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4B2606A31D
	for <nova-gpu@lists.linux.dev>; Mon, 14 Dec 2026 23:58:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=lNawSz0b
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2CBD01F00936;
	Mon, 14 Dec 2026 23:58:12 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797292693;
	bh=Uqh4wfedg8R5IuCIfRWR+Ik9kgIAHMeyKjbOf2Vm+js=;
	h=Date:Cc:To:From:Subject:References:In-Reply-To;
	b=lNawSz0bgy/i0fprTlTzOQbXj7IL3a5kc5R81Wy6lgtSyXob54Qd9jRu0fmfI2BkG
	 gBqLMd4sZvsO55mK3md+U+bNcCC6oupGQ6/DmVBNClgEu0WAtz5kwyy4YUTkyV3Y9B
	 yHYjSm83Onxk6AAQNPN5S16s+joxKSP2gZnWrPOc0kHorUXV1spuMC86KAdQaCZ0nF
	 75WGzeS4u/8YES6uubhDBtbVqrvM9gbuv+tivdcdDFqlJR+5Ltiss/hq8MTwbjh9qg
	 Rq1s8d9RgV3gvGNvV1a8wCp4MDY6Y4aXM/KWkcEa9tMvZquv6R0sKW0dOw2XwOftUj
	 IS4kA6uF8SIaQ==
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
Date: Tue, 15 Dec 2026 00:58:10 +0100
Message-Id: <DNKV33PH1T56.26QGCCBA6SCP@kernel.org>
Cc: "Alexandre Courbot" <acourbot@nvidia.com>, <jhubbard@nvidia.com>,
 <ecourtney@nvidia.com>, <nova-gpu@lists.linux.dev>
To: "Timur Tabi" <ttabi@nvidia.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [RFC PATCH 0/4] gpu: nova-core: create per-GPU misc devices and
 an ioctl interface
References: <20261214232400.2459837-1-ttabi@nvidia.com>
In-Reply-To: <20261214232400.2459837-1-ttabi@nvidia.com>

On Tue Dec 15, 2026 at 12:23 AM CET, Timur Tabi wrote:
> Add a stub ioctl interface to nova-core that is exposed via the misc
> device layer, one device per GPU.  In order to make GSP-RM calls
> or access the PCI device, the ioctl handler grabs a NovaCoreApi reference=
.
> But since the GPU can be unbound while the file descriptor is open,
> we need introduce the GpuGate mechanism for grabbing a NovaCoreApi
> handle only if the GPU is still available.

Seems there was some misunderstanding here. My suggestion was to bypass the
'static lifetime requirement unsafely and ignore the fact that it is broken=
 for
your local development, such that you can focus on working on the code
miscdevice will serve eventually.

This is the wrong approach and the synchronization belongs into the miscdev=
ice
core code on the C side, there are also existing C drivers broken due to th=
is.

I already have patches [1] to address this properly in the C code, migrate =
the
Rust code, fix a couple of preexisting bugs along the way and add support f=
or a
parent (bus) device. Please build on top of those. I will send them out as
proper patch series tomorrow.

Thanks,
Danilo

[1] https://git.kernel.org/pub/scm/linux/kernel/git/dakr/linux.git/log/?h=
=3Dmiscdevice
