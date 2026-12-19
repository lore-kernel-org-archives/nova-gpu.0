Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=185.70.43.96
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797687784;
	b=TLuvffpnBA4010WK71YCAh5h1gh9VwbzV99M/K8mxWjtsNL4z4P606X+lIpXwNP6Xg7f
	 236LqxsXRVWl4F/aMlnnALh4ZNV8AcuDeLV463gRYjLHXNrjtlrs91PU8x0JtLqmUqA26
	 HwbtYsSrI9dQAW6TwIZk1SVil+3VcckeA8ckq+L8hkMtBgcchcJcmv/QAkdpmmE8ZYwbd
	 N7eLZ5huAxZaqMCJDDp557DaLFPaJAWdv3zMpSLeRxOiaXfVBzw52sqMmEZ8hHuweqiQ+
	 9ZXgsbv1FZkYMkQ4kI6VeTM3uSMUOOANxv46MYoCB1ifyAhYw5ZFH2DVinsDY1DahEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797687784;
	h=DMARC-Filter:DKIM-Signature:Date:To:From:Cc:Subject:Message-ID:
	 In-Reply-To:References:Feedback-ID:X-Pm-Message-ID:MIME-Version:
	 Content-Type;
	bh=WS47Iha4wqsBd/yWbOVSqjLB/zOG1fXcp0qCQ/AQjzE=;
	b=IdGpaS+hR/YPOU8hfbjgK8+Mndj8u01lb/yXAEdDcP9Lyus+DaU8D2gDAe+QL97weMuT
	 8ln6U1/IKZrJz2hDu/PMWOLvHIXps7mz1yo7QIj8nJ9+cj0/PVsYtAFxKY9OZnxRHvVd1
	 tuHlZiQLzSdYr9T35nWI2jly+ESom6tD1Ic8jvrRwaEEY3L7EqL7FwApGYlwPDVMBbxiC
	 qgFQQzfa/vyVcHr6cENwr4AZ+xf0W0aE+ueiXMPbgvMJtQhcXp4lG+/yX83cqxBYdZfYg
	 IddJ/5wz8qGs2ygflxhfQBbl894nAIgiuN7t2sCJVWf+JjV3l/KKrYBs+l7W0RdjCdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=vgpu.io;
	spf=pass smtp.mailfrom=vgpu.io;
	dkim=pass header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=CrGsgZwV;
	arc=none smtp.remote-ip=185.70.43.96
Received: from mail-4396.protonmail.ch (mail-4396.protonmail.ch [185.70.43.96])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7E886606A333
	for <nova-gpu@lists.linux.dev>; Sat, 19 Dec 2026 13:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7E886606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=vgpu.io
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=vgpu.io
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=vgpu.io header.i=@vgpu.io header.a=rsa-sha256 header.s=protonmail2 header.b=CrGsgZwV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=vgpu.io;
	s=protonmail2; t=1797687780; x=1797946980;
	bh=WS47Iha4wqsBd/yWbOVSqjLB/zOG1fXcp0qCQ/AQjzE=;
	h=Date:To:From:Cc:Subject:Message-ID:In-Reply-To:References:
	 Feedback-ID:From:To:Cc:Date:Subject:Reply-To:Feedback-ID:
	 Message-ID:BIMI-Selector;
	b=CrGsgZwVE+M85pFL0XBrnTr40e53DyedGvExg6Ukqw4fCFaWrwF+Y2IQYSMDKxraw
	 U2Lp6oEmByGi+MdrOlTLGFdK4QX0Xz88w86FPbGyEMGF8TSMh25D2jCvDLsJH7lR01
	 G9lo5xG+bQkKQxYpFIeBfHoJAkn0HLxoI+akCqqLQNQGdTdI+0OPkKt0oL+y0h4j/L
	 mA9PGQJOcrmHZPKnzGn/yn5mVraEJlcrOTDXct7MvzC3i6bP/tYupGWWhngvhAO4po
	 yrBKNOu3RF1+V8mx8BUrOljwJ2hemrFSAaAD+uSIc753h5BWJ0vqvHUtmkgn8SXlzi
	 kMFnpTFpxlOAg==
Date: Sat, 19 Dec 2026 13:42:57 +0000
To: Danilo Krummrich <dakr@kernel.org>
From: Arthur Rasmusson <arthur@vgpu.io>
Cc: "alex@shazbot.org" <alex@shazbot.org>, "jgg@nvidia.com" <jgg@nvidia.com>, "kevin.tian@intel.com" <kevin.tian@intel.com>, "kwankhede@nvidia.com" <kwankhede@nvidia.com>, "acourbot@nvidia.com" <acourbot@nvidia.com>, "airlied@redhat.com" <airlied@redhat.com>, "simona.vetter@ffwll.ch" <simona.vetter@ffwll.ch>, "aliceryhl@google.com" <aliceryhl@google.com>, "lyude.paul@maintainer.cc" <lyude.paul@maintainer.cc>, "bhelgaas@google.com" <bhelgaas@google.com>, "kvm@vger.kernel.org" <kvm@vger.kernel.org>, "nova-gpu@lists.linux.dev" <nova-gpu@lists.linux.dev>, "dri-devel@lists.freedesktop.org" <dri-devel@lists.freedesktop.org>, "nouveau@lists.freedesktop.org" <nouveau@lists.freedesktop.org>, "linux-pci@vger.kernel.org" <linux-pci@vger.kernel.org>, "linux-kernel@vger.kernel.org" <linux-kernel@vger.kernel.org>
Subject: Re: [RFC] vfio/vgsp: mediated vGPU driver for GSP-capable NVIDIA GPUs
Message-ID: <wREQpYucUfOqJ8m_J8-lQrhQFNlpXLgtfJal3ORcqH3x_MnPOK4bGVO5RcOq57emhOhLjns5E16SsfDOOcx1b-6jaIQoQOEiKLcz2nW1-qA=@vgpu.io>
In-Reply-To: <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
References: <ej_U2pF-aqS60dreyWnTAn4m_wJ8RtfHCNK1UkBJ3cdllQDH-qVlbT3psKJkHQ7aGzKEJsbo8W536CjEHUqqwb4H8WzhDsHDjen2NYAwcj8=@vgpu.io> <DNOPHV1U3AJ0.2XF7V3PC8J0UT@kernel.org>
Feedback-ID: 83849675:user:proton
X-Pm-Message-ID: 9a794764b020868426fa3957e33c8cc87922df13
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: multipart/signed; protocol="application/pgp-signature"; micalg=pgp-sha512; boundary="------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4"; charset=utf-8

This is an OpenPGP/MIME signed message (RFC 4880 and 3156)
--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4
Content-Type: multipart/mixed;boundary=---------------------3944c88e6c464ec4596995f42be0cdae

-----------------------3944c88e6c464ec4596995f42be0cdae
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain;charset=utf-8

On Sat Dec 19, 2026 at 1:26 PM CET, Danilo Krummrich wrote:
> The Nova driver project provides the designated upstream solution for
> the hardware and features described above.

Hi Danilo,

Nova's vGPU path (Zhi's vGPU manager and VFIO variant driver on
nova-core) is SR-IOV based, so it only covers NVIDIA's vGPU-capable
parts. vgsp targets the GPUs it does not: GeForce and other non-SR-IOV
parts, running unmodified stock guest drivers.

Is mediated sharing of non-SR-IOV GPUs planned for Nova? If so, please
point me to it and I'll align with it rather than duplicate it.

If the answer is that this should be built on nova-core, I'm open to
discussing what that would take.

Thanks,
Arthur
-----------------------3944c88e6c464ec4596995f42be0cdae--

--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4
Content-Type: application/pgp-signature; name="signature.asc"
Content-Description: OpenPGP digital signature
Content-Disposition: attachment; filename="signature.asc"

-----BEGIN PGP SIGNATURE-----

wrsEARYKAG0FgmsmidMJEJZwgIvQZNQcRRQAAAAAABwAIHNhbHRAbm90YXRp
b25zLm9wZW5wZ3Bqcy5vcmdBwQ6H2CXb8pxvEwt2bodzbi1H2O0K2nuwkdH3
r9Jk9xYhBJ78HALm50On/E8sR5ZwgIvQZNQcAAAefAD/eFwNg7GVaFrC6eWq
mtINTaSdRQHj0ueKNIEYghVrZ54A/1Q6LueRa2PiS+z+46036bNUWxIAQwN8
XqgAM6d5B0kD
=rrMw
-----END PGP SIGNATURE-----


--------c904cda020ae502421181652b3aaa7151f70acdf03578f024cccc752d86e25e4--

