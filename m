Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796269880;
	b=yo76+x52rFdDtvKHsomWYstSFQC3leViqz1i8aG53KUYtPFg4vh9YwYffRqCH0H/481v
	 UY69itg/bKXRMgoznpi589CiLOURsJKZXRS+VfAZtN4urheHRdVQmacfzouTA21dN4PcP
	 MZOVcUZn91wg8mY26EkEvNJ3q6DzkLVEx4rHyZnKsxGt0DVncT7JctsQp4NbMRu9myYAy
	 xuV7wIhlTnlBegDy/oAjdPxazFld9ha+kwnCJM+dhU1j8yXkU2nPhx9aNR7yhmc+t8KTp
	 axW/ruX+DA+MIRDeabmCbATibi3VwLSQrREAyn3xLcjIdEq3lI0x0ua0oZ8NmbxI3Zw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796269880;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type;
	bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
	b=wKzN84toqfQj84jDXiKEPN/d9t/C3+9oYuNCaYToKx1vOcNQcE88D48g++TpJSFfNPwP
	 mrit0edeXxjdjP+N5MXJkWAAKJEqglM8xDjZ0xMkRXmPzU2oHnpV8HVE2xrBYkb4qbNnl
	 Frd+CN9/UmTsD7uR12Qahw3t5syUAY4pqdFx9ZUAugeXuzSyJN041ov3X3rIV6h6kat9K
	 OrPjj7M6AU/F3BiZYceBjxngSPg7GUFT/96BNQhL4c0uMWF3sJPDF6KcgcvKPkSOPB7rz
	 U5YByBJ4/nuGpjF+PeE0HGPktMcRa52YwJzgT2s+9AiSSkcsNWnP8TwvO6Wa674GvgQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unQBaNMu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.219.48
Received: from mail-qv1-f48.google.com (mail-qv1-f48.google.com [209.85.219.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5877E606A322
	for <nova-gpu@lists.linux.dev>; Thu,  3 Dec 2026 03:51:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5877E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=unQBaNMu
Received: by mail-qv1-f48.google.com with SMTP id 6a1803df08f44-92134c4592dso118211446d6.0
        for <nova-gpu@lists.linux.dev>; Wed, 02 Dec 2026 19:51:20 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796269879; cv=none;
        d=google.com; s=arc-20260327;
        b=AePfbXVnqNHchnm59L1LxhCWVUzg6kiAgh+Yt4fLZUHagw8cfv291AF6t2M9WYuJTL
         g8NtmHPk96NmiJJBJsrCbeJ7IMpEMxg8cyAQaiISLg1x2M9Q0/+PWFz1TOsUKHlO5GVh
         abVNhUohQYEDp4RSbd+nKUJgXxbk3tRXbKMSxU2zHH7WKkz+8m4RDFWpBUGfEzNOaX1f
         rt57dx8l54Dfjf/v+bDJ99n8Ja2dWa2z9efVoAT1YKwurMMYoEO6tfknpDG/K8fgLtmq
         Sw7aUkWsErSf6QJKrj7rt9xOwv2kkUgng/upOhee6VO9s5HD+FWVWHRH4fXIN+JOg+16
         ZLtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
        fh=z/NAZheY7VyV5+0/5moJZusHFVOFo27zkIdJTnnru/c=;
        b=fZdbSY3lFdhmB9/pceojI1YoUKMv/FhlmMBg9VfRmo+5GxxSY1he/s4dJRP2d8m1sS
         1+w7+pYWl1ybWIQqFuZw6zdXIG+AaknSNV2rDLJMEfhDIUK+32QvvB5q58csed2oVMvy
         FVvNNpKiTlVGSvgq2ua1hI1cVAKUo/Ie53kssR2Sud6nNR6mN2vDZgnRPJsnFLqtcwSm
         VPfeVLUbHbR1an8TFp11OldvpdU/wXip/HwuuvPJy5+683sXCFSIC28thbClKWJ1V9JM
         GRgP6f1/QtRLH70f+Cq7Va/NmDUIRM2UXgkb2WsHHlsFm1zKFvUmdPE6sM2L4Qb7dojO
         u/Pw==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796269879; x=1796874679; darn=lists.linux.dev;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
        b=unQBaNMusZjDNN7goqtgtz9A9qjRvDZu7K3v7p2bkxxvyMe29hopi2rDrk6c4zu3QE
         Qz2ewpAgj3phfFOMmjEFRMrUmU7Xb9Ku2hzIAm1kYE470xcu4aP9LinQ/UnMCIE/8lZV
         eNdblQh5M0E/oiNFl9Kn41XRLLgJI/YQB3iDIxGcWI0gXc8s0npY9uieO1NiOsyjGGNW
         FS1fRZg0LxGKZFcHAcz6kk9kTMWD4OMpsrD3Z8JQyGO/4DgfNOYZNk/5q31o4Bn5ke/x
         GfJLjEeIEuhJ8NuOiCLZeD3Jxe0uDKPy113JsS1YGJs3PVKNbvNR9DqaLl96GlL89mvO
         tMLw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796269879; x=1796874679;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gYXJ4lwbEzdhLF7lUBUkXJyBgpkbLDHcaSknjEIYFoE=;
        b=JlYDborUQE8mYdx8jCMhV7EZVEy9OHohMP4Ed5XKKHBu7C+8d8ahbvokkSnI825R6V
         g8au8jGKp37rBLc1Q+UIIhELNfMrTtleHpS0JF6OUK2wAuDZqOZso2XCyCtMFB5LX9mW
         x6OeZiQ2wzfLuZBX7IBlo4hrT8xX8sWQs+/XkKBHlVnLIRwcIxchhlCXtSMIIAR0EoZ2
         dTwxII2VCwQ6e96FK5Mth68VVDLZJ/ksm7aoi0V7jy33bRFcY9YfdYyi9L5kuIcduNPr
         g9geHC//DB86ZhUW+kDDwGJsLsPqWiIMZL3q+CAvkwiJSoGpO52aL3yYy/RDrfW6IYmS
         S/6g==
X-Forwarded-Encrypted: i=1; AL+hErFQ3qs3PDIIV2YLSF/c+N41vBbDTFIbSbwBr0jbg3h/xOe1K5ILBCisCPTrhl1g1X3uhxo45N9nzQ==@lists.linux.dev
X-Gm-Message-State: APuU4Z/04EQpg/uHx5AM5VCcasIyZgRxnTcmk2Saw9EuyNkIbBAt58Cr
	BTRdM8SvH7PDrXnbKp+HWtwRsg7tB4ZMa9m4p91pZl0pVSe3SR00kCCrONUP8rlO/1eQMp+MYOx
	b0849EIeRACR6QskapkRmsHFXGfcRktk=
X-Gm-Gg: AZFdTZfNZAHVzuYItwW++7qdtGujUDwsFaxHEc+90iIiOoOeCBsZo1p0ApoiiCuNCCV
	NoI9ZmnFA1pkg60Vd1J4d39zJU0g2jzECgcxKzLD9+37zoFO9jhHfG+2Rdz6g4Vpak/gWgEPeab
	aWmOUiDDgRKk56Qi2DT9RvGTU4PxJ41ZhIjolPtbs7AkQTSLPSMttPXaoppLRckuNI0730SA6cA
	fnyj7LhUsMInXeUpKov7JbIZdjliruGlXFLTRxRO6PykTOrMAEAyBEJS+BolG3650P9KWOS0ag0
	PpOKnkPmRXUIecF9gepj5ou3d7MtdPlMHzTd1l0Gz3RscHsAs0XE8rV5JNsUHo20vw/zn2hg5LX
	33TZhGdXVu0i6Pl/0qn55xg3OhUJ4AtLEAkNVNJkPMwMuWNOAIDg7LAM6Bhigwtjz75DYLakTBz
	fpcJGQdSnl59h49TnPnfa/aQ==
X-Received: by 2002:a05:6214:f09:b0:921:167f:740 with SMTP id
 6a1803df08f44-92134988d40mr818989006d6.2.1796269879273; Wed, 02 Dec 2026
 19:51:19 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261124-nova-nouveau-gsp-v3-0-e1440479ded6@redhat.com>
 <20261124-nova-nouveau-gsp-v3-2-e1440479ded6@redhat.com> <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
In-Reply-To: <DN3IDZ94G4NN.1FUTSE7B4G1ZK@garyguo.net>
From: Dave Airlie <airlied@gmail.com>
Date: Thu, 3 Dec 2026 13:51:07 +1000
X-Gm-Features: Aa3M54r3ocOznxEaGi59s1nEsP2qp8V3bcSuDoPzJ7li1ecScFdceZUZgXMiLa4
Message-ID: <CAPM=9ty4D=Puo4C5-B9fDtGNSu52h-ZUQgaiNBcw0LeXxfh6Dg@mail.gmail.com>
Subject: Re: [PATCH v3 2/2] nova-core: only bind to GPUs when explicitly requested
To: Gary Guo <gary@garyguo.net>
Cc: airlied@redhat.com, Lyude Paul <lyude@redhat.com>, 
	Danilo Krummrich <dakr@kernel.org>, Alexandre Courbot <acourbot@nvidia.com>, dri-devel@lists.freedesktop.org, 
	nouveau@lists.freedesktop.org, nova-gpu@lists.linux.dev
Content-Type: text/plain; charset="UTF-8"

On Wed, 25 Nov 2026 at 00:26, Gary Guo <gary@garyguo.net> wrote:
>
> On Tue Nov 24, 2026 at 5:50 AM GMT, Dave Airlie via B4 Relay wrote:
> > From: Dave Airlie <airlied@redhat.com>
> >
> > nova-core currently binds to every NVIDIA GPU it supports
> > (GSP-capable, Turing and later GPUs), competing with nouveau for the
> > same devices.
> >
> > Add the NOVA_CORE_BIND_GSP Kconfig option (default n) and a bind_gsp
> > module parameter, defaulting to the Kconfig value and able to override
> > it in both directions. Unless one of them requests binding, probe()
> > rejects the GPU with -ENODEV and leaves the device to other drivers,
> > such as nouveau. The PCI driver still registers, so module autoloading
> > via modalias keeps working when binding is disabled.
> >
> > Signed-off-by: Dave Airlie <airlied@redhat.com>
> > ---
> >  drivers/gpu/nova-core/Kconfig      | 21 +++++++++++++++++++++
> >  drivers/gpu/nova-core/driver.rs    |  4 ++++
> >  drivers/gpu/nova-core/nova_core.rs | 23 +++++++++++++++++++++++
> >  3 files changed, 48 insertions(+)
> >
> > diff --git a/drivers/gpu/nova-core/Kconfig b/drivers/gpu/nova-core/Kconfig
> > index 2e11e46c99c7..058742d50692 100644
> > --- a/drivers/gpu/nova-core/Kconfig
> > +++ b/drivers/gpu/nova-core/Kconfig
> > @@ -30,3 +30,24 @@ config NOVA_CORE_SELFTESTS
> >         logs its failure and lets the probe continue.
> >
> >         If unsure, say N.
> > +
> > +config NOVA_CORE_BIND_GSP
> > +     bool "Make nova-core the default driver for GSP-capable GPUs"
> > +     depends on NOVA_CORE
> > +     default n
>
> Quite a few distros have script that automatically select Y regardless defaults.
> What about just using !NOUVEAU_CORE_BIND_GSP?
>
> > +     help
> > +       Make nova-core bind to all NVIDIA GPUs it supports by default.
> > +
> > +       By default nova-core does not bind to any GPU and leaves NVIDIA
> > +       GPUs to other drivers, such as nouveau. Say Y here, or boot with
> > +       nova-core.bind_gsp=1, to make nova-core claim NVIDIA GPUs
> > +       instead.
> > +
> > +       nova-core is work in progress and may not be functional, so this
> > +       is intended for nova developers and testers only. When enabled,
> > +       nouveau must not bind to the same (GSP-capable) GPUs, i.e.
> > +       CONFIG_DRM_NOUVEAU_BIND_GSP=N or nouveau.bind_gsp=0 is required.
> > +       Otherwise both drivers compete for the same devices and
> > +       whichever is loaded first wins.
> > +
> > +       If unsure, say N.
> > diff --git a/drivers/gpu/nova-core/driver.rs b/drivers/gpu/nova-core/driver.rs
> > index d6bc972d47c7..e89967ef0cd5 100644
> > --- a/drivers/gpu/nova-core/driver.rs
> > +++ b/drivers/gpu/nova-core/driver.rs
> > @@ -105,6 +105,10 @@ fn probe<'bound>(
> >          dev_dbg!(pdev, "Probe Nova Core GPU driver.\n");
> >
> >          try_pin_init!(NovaCore {
> > +            _: {
> > +                crate::NovaCoreModule::check_bind_allowed(pdev)?;
> > +            },
> > +
> >              _: {
> >                  pdev.enable_device_mem()?;
> >                  pdev.set_master();
> > diff --git a/drivers/gpu/nova-core/nova_core.rs b/drivers/gpu/nova-core/nova_core.rs
> > index 84f777844592..483e5c1d427b 100644
> > --- a/drivers/gpu/nova-core/nova_core.rs
> > +++ b/drivers/gpu/nova-core/nova_core.rs
> > @@ -68,6 +68,25 @@ pub(crate) fn debugfs_data<'a>(_dev: &'a device::Device<device::Bound>) -> &'a D
> >      }
> >  }
> >
> > +impl NovaCoreModule {
> > +    /// Check whether nova-core is allowed to bind to GPUs.
> > +    ///
> > +    /// Binding needs to be requested explicitly, either through the
> > +    /// NOVA_CORE_BIND_GSP Kconfig option or the `bind_gsp` module parameter.
> > +    /// Otherwise, NVIDIA GPUs are left to other drivers, such as nouveau.
> > +    pub(crate) fn check_bind_allowed(pdev: &pci::Device<device::Core<'_>>) -> Result {
> > +        if crate::module_parameters::bind_gsp.value() {
> > +            return Ok(());
> > +        }
>
> This will reject binding via sysfs, which I think should still be allowed
> despite CONFIG_NOVA_CORE_BIND_GSP. I wonder if we can support such cases just by
> setting ID table to override_only if the config option is set?
>
> If module parameter is set, then we can pci_add_dynid to add a match without
> override_only being set.
>

While I think it "should" be allowed, it's not a simple case to just make work,

the current override stuff is vfio only so we'd need to extend the PCI
override, which I think if this is something we want people can do it
later, it's over complicating this series, whose main goal is stop
distros doing stupid things, not enable users to do more stupid
things.

Dave.
