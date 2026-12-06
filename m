Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796574783;
	b=zPt+9fZJRDq/k9EoFcq/mFQqDT+fmA3YfXIKWfSFpwHXhlnyW8o7sw4yIX4j+WlFknqx
	 ElhxZjVDSY2AZU1ryVTXg7Ifk1Owq75HsUpRw+KzHx1bfJGyXw8feOroU7eAlfos0nV3+
	 OO2veBrAhT7YhLApNNqplnBA0GZWfyb/xPy+B+yNMm3UgnwghDtLk+l6mSDcsBa8xLnNa
	 5u2yOJzk8YUES+VrtCYcm0cTHfKgj/XvB9oiV5kKwCrAoQPaaWCDMpZNJ8QNj3f75x8Op
	 cUPfjcC43tVBPV5tfZjUzH7vXRTLAcYd/3Q2kmKjRCUvvAzH3e05ABbRs7LCI+YpaTA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796574783;
	h=Received:DKIM-Signature:Mime-Version:Content-Transfer-Encoding:
	 Content-Type:Date:Message-Id:To:From:Subject:Cc:References:
	 In-Reply-To;
	bh=JZ64t+TCbFIgBIfpRk49xKbOpNnDq0m1vplktqY7/38=;
	b=uVuoAosb+py0BWpO6iQ34Zv4DVSBsP1K+xc+3wbFG90CwMnYUhtFdz7dzzBWWHS4MVko
	 jlIZCcQ5BDdlSNazfrIP43lj2qNVimloYViIORWCiV/Aa1ksTIJG334Smz0laGPSeNV+k
	 R/D6wDdwt3PmlAdFqd7/FOJM+FVRxjB1EuQv6THnR3VgBNELvwui3KEX6zzx4VGQm4lxD
	 Jr52bxaS2mDl30EkRwLK88R99F61kK4ajymfQkRgsTQmMlAyJwh0SGQA4cS7jv4auZpz5
	 FP1hBFXKyABxdVL9DhY/0RSaU+M+BjWZyWHB5v2jeW2GGBOk3BHEaalXJFs3bgrXeIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3n7GtjN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38109606A31F;
	Sun,  6 Dec 2026 16:33:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=F3n7GtjN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 116121F0092B;
	Sun,  6 Dec 2026 16:33:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796574782;
	bh=JZ64t+TCbFIgBIfpRk49xKbOpNnDq0m1vplktqY7/38=;
	h=Date:To:From:Subject:Cc:References:In-Reply-To;
	b=F3n7GtjNE1JG9jFrkA3gLhljcg3uNPqBE9PewUIX8Zc9Dg+sqWac40om1kRlTMlLM
	 dY54rsoWbXgCCIDVgA4oWYv4HwWxyl0PdZ2Pc8Qcg1mLtXvUun0zEUofpoZdlJ8XED
	 GNFhPDVl1mOoYh64I7QXr6GcnsESmbBo6EzLmefuVlqUpDVowXxjt+p2bWBwGABjgT
	 VrAD4ef272cZFeWahtomeBNAmQ42bHukSfpq1Mnojah6o6vo8/YrImNa+TtUbjSxE1
	 Kn056/lyOuxGjeX2wK+y7vJm7lgmnRHf8B3P8C5730aYlKceFPBmveRWFsT9FRuEmT
	 HOapAPrnXPEkg==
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
Date: Sun, 06 Dec 2026 17:32:59 +0100
Message-Id: <DNDSLVVDMW6B.L7Y9C4EZ5EY9@kernel.org>
To: "Dave Airlie" <airlied@redhat.com>
From: "Danilo Krummrich" <dakr@kernel.org>
Subject: Re: [PATCH v4 2/2] nova-core: only bind to GPUs when explicitly
 requested
Cc: <sashiko-reviews@lists.linux.dev>, <sashiko-bot@kernel.org>, "Lyude
 Paul" <lyude@redhat.com>, "Alexandre Courbot" <acourbot@nvidia.com>,
 <dri-devel@lists.freedesktop.org>, <nova-gpu@lists.linux.dev>, "Gary Guo"
 <gary@garyguo.net>, "John Hubbard" <jhubbard@nvidia.com>
References: <20261203-nova-nouveau-gsp-v4-0-eb3e5e111968@redhat.com>
 <20261203-nova-nouveau-gsp-v4-2-eb3e5e111968@redhat.com>
 <sashiko-outbox-247156@kernel.org>
In-Reply-To: <sashiko-outbox-247156@kernel.org>

On Thu Dec 3, 2026 at 5:37 AM CET, sashiko-bot wrote:
>> diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconf=
ig
>> index 2e11e46c99c76..a6d8797d245ce 100644
>> --- a/drivers/gpu/nova-core/Kconfig
>> +++ b/drivers/gpu/nova-core/Kconfig
>> @@ -30,3 +30,24 @@ config NOVA_CORE_SELFTESTS
>>  	  logs its failure and lets the probe continue.
>> =20
>>  	  If unsure, say N.
>> +
>> +config NOVA_CORE_BIND_GSP
>> +	bool "Make nova-core the default driver for GSP-capable GPUs"
>> +	depends on NOVA_CORE
>> +	default n
>
> [Severity: Medium]
> As reported by Danilo Krummrich on v2 [1], should NOVA_CORE_BIND_GSP depe=
nd
> on DRM_NOUVEAU !=3D n && NOVA_CORE !=3D n instead of only NOVA_CORE?

Or just

	depends on NOVA_CORE && DRM_NOUVEAU

It would be annoying to have to remember to explicitly set this to 'y' even=
 if
CONFIG_DRM_NOUVEAU=3Dn.

> [Severity: Medium]
> As reported by Gary Guo on v3 [2], won't allmodconfig, allyesconfig, and
> automated distro config scripts that select y on new booleans force
> NOVA_CORE_BIND_GSP=3Dy despite default n?

I'm not concerned about allmodconfig or allyesconfig, and I don't think Gar=
y
brought this up.

However, he did point out that some distros force select 'y' on new boolean=
s
despite there default being 'n'.

I'm not sure I feel any responsibility for such a distribution, but we coul=
d
theoretically turn it around and add

	config DRM_NOUVEAU_BIND_GSP
	bool "Use Nouveau by default for GSP-capable NVIDIA GPUs"
	depends on DRM_NOUVEAU && NOVA_CORE
	default y

instead. Personally, I'm fine with either. If we keep it as is, I can add
&& DRM_NOUVEAU on apply.

>> diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/=
nova_core.rs
>> index 84f7778445926..0aaf4f6c07f83 100644
>> --- a/drivers/gpu/nova-core/nova_core.rs
>> +++ b/drivers/gpu/nova-core/nova_core.rs
>
> [ ... ]
>
>> +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<Core<'_>>) -> R=
esult {
>> +        if crate::module_parameters::bind_gsp.value() {
>> +            return Ok(());
>> +        }
>> +
>> +        dev_info!(
>> +            pdev,
>> +            "Not binding to GPU; enable with CONFIG_NOVA_CORE_BIND_GSP=
=3Dy or nova-core.bind_gsp=3D1\n"
>> +        );
>> +        Err(ENODEV)
>> +    }
>
> [Severity: Low]
> As reported by John Hubbard on v3 [3], isn't this advice misleading on
> pre-Turing GPUs?
>
> PCI_TABLE matches all NVIDIA VGA and 3D devices, and NovaCoreDriver::prob=
e()
> calls check_bind_allowed() before identifying the chipset.  On pre-Turing
> GPUs, enabling bind_gsp still fails later with -ENODEV; a shorter message
> like "Not binding to GPU (bind_gsp=3D0)" avoids misleading users.

Same here.

> [1] https://lore.kernel.org/r/DN2OVF03FAL6.2EKLEYINW79YO@kernel.org
> [2] https://lore.kernel.org/r/DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net
> [3] https://lore.kernel.org/r/95e63e66-1143-4c81-9206-68149ce00071@nvidia=
.com
