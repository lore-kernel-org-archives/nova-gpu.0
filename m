Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796042038;
	b=f0Gd9NsJGKmhdg8dQPkHfkVjp70BAWO8hYEi3Y5KBrlq/4er43er1WI1b6wLNhXo+KtR
	 POjmaFbort5DHQhd7bQfdwHrT6bhmJnIzBIJxVYhNzzDduZPdPODRsFxBtQcFrXiW4m/Z
	 571GtbKh76h1+mTXf5VKmx483gX/sadMWDBkJ30d6Jib22+CKHR4fXSXMna3H+H0Ov4zn
	 FnlwJCX1XzrU/HJ7Ckuqa2jYVxhGSZTsJBy85ULFhhcY/QkeTz1xWmgLMY67Dht6W3jEA
	 LzM74yvKRAhRDC9OAHAJU151oc2DRhz8xPw3U0yIQ1P2SBsm+F63VxVxymarIQuFniA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796042038;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
	b=5hoMIUqqAJCgscmNDZMUJmVdMZmAtdccJ030kJDhEB3L/XUql/YbVdTVa6kmAbrefIv1
	 twfhHwMxcflV27gFOjeVhJas+cee0n5BvKtqp1DLrTeNFKeGpBYW2eTIZCXlXGJvdMgMH
	 Y87m3bABnE8nozoK2/qFSeADadgLdIwG5uuCnjUp9NWXfqb+r7yjgiHPmj/LB+DWPGeQV
	 4swCdA2IyMlYuodsK4nKBOllW9wnHbGjU8ryHEa/jE3ZoXpJ9K0uh83RDqRHyDgDoy77d
	 AzSQE43c6tte+mLmJsG/9ciIHbjRKxeZz9+gifI/X75+kYUzTLDAoJSt96RNRUp8v/w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BCsJO+Gj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 273AC606A320
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 12:33:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 273AC606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=BCsJO+Gj
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4ba013938d7so98615675e9.2
        for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 04:33:57 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796042036; cv=none;
        d=google.com; s=arc-20260327;
        b=p4c3Z2hKw0o9sCq3MhlEf2cx4/oCpbnC8EpZzHTXhMNx4wboakKgGQH17qQb1lPY9w
         a/G42dnzj+Dj6hMPwlSFvIvrS4DGOo+/Z2GSl2GLH4CYK7EwxV12TdGaTePPeSLEbEE5
         Ee9vV3iMuhOzHKB7Iaq2bFac9ycyDMEBlESgx7icUVQS9hajpdRIdsBnRrKcHhwIcPb9
         V4ObHDKz7XpliJX/aaGkzEgKtW68PaPzKSUN6xAVz2P4i4NblSR/4EtUXmyblB6Q+axM
         5BPA3PAxiokPq/QmzX+TCNlPVtVCebLLz8fRDX+NU+X0VmnIUNjN+5gTo2DCmm9LUWpl
         mHwA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        fh=VgVRJE2yIRbkWKxmkBwoJElp5OdkYRRpx+5u2hJOM7U=;
        b=d0nJaP7u+5ogyVuvD2zGQJg0GK87C/jeVnLfKDa8GHN7Ao53TTYywTO5XKufykK9pS
         K6qGLsMuMRsZfzVe6SeBpMI/Os5YyIpfcU5qysNI3GCyq1f3idwLeVadOSCji/DZrjjz
         T43uQutKKo9BQKo82UwIcz4Q9ynQbdQHoJGAj9eFkHE71jCqXxYtsi7TrEFll50HwEQN
         HUNBXHE6RSCgC2zd6mJgsaZsSBCQKZrMnzeQoVRnWFyG3Ox6ZN+hoPudxMssh8+2WaZi
         AzmWtHHcRD+dSE/YELcV8xVcMRkSXKCX8qws+m+UK22huWfd2+aoeI3JgGFVzM49Vux7
         9+4A==;
        darn=lists.linux.dev
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1796042036; x=1796646836; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        b=BCsJO+Gj4Q4k+qwxb3fy8AbPOKkkutJZ0IsLYW2lsDWDDhD+yA+n+ClzcNmwawvuc+
         DTHkKE57BHs09yUcmMzI3b/aZgql34P7R7XWNCKAtzD2WoHp2iVL3rkvSyUJ27qBAB0T
         NZmqzK7EjhYpyIqHV3iFwyoZ8XKZMQa7h0ZSUjlHxr0tNyEE7COeVlflVvN1pzXpFhN2
         8Izvk4zOH6InvkMmNauEsLlYDBQ7G61v63bfwLnJE67fLCOq7Zcmm2WjZaDbD2K6XMDD
         CAdCadg6eDX30EtBEudmtb7qxw0fCvkcCPT6sNajE/NnCunX1hNYOZZLab9+mP9uQP+p
         Qk5w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796042036; x=1796646836;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=KxoKZwcjK1llSp3j4h8AGmwnjvh8sqh2koWA9F7RHWk=;
        b=DC1abE/vCrDImODNebMNAsPasUTeMbIhkK+7qgPu4Hy+LTyktu3rEfIJtXe/gwDkxI
         X+7v76KHxwcqx+uq++silY3qAn7rEN3d0Q1xZBgdzdKo3cr5aNhaarwMJpdGGKC7lHkY
         PQS1F2wUPZaKyv1RemV4PE34Zr+LFd5sQ9vXxyL8X6gbSwxFWzkIeqwFucry0J93PaNq
         1KRw7+Q/Ps/GMl2FNRE2J4+mCBBnknlMWcAdVeA2QidOIwVfs8QXQ/LEuv/a0iXVTdqN
         xuuslSAb1EwLRLbexqPaS1AxCeRV3JHUPNBDDr6MToCG0kMMBmkWHFC7H1XycJDACmwW
         +Awg==
X-Forwarded-Encrypted: i=1; AL+hErGYcI6jfqckTMcZSYzahAXLga6ltudZkQ1AOOm/cENLVbgSE4Fr1Dl7PWVarJVeMqy3yIHlYatq3A==@lists.linux.dev
X-Gm-Message-State: APuU4Z/y69J7coEmYDv6g98NuK8aSqiSuyQh2jMTNTV7GadZpoV5tDO4
	Jli0hNfXGH6g1ttdNDuHvZxIywaN5hFbTFeOUuMYSyZ4zvLD9+B8kaC1FwqGUsVAF2qIE7cAo6S
	cK+zQZgCQYasQvkYO6L/DxISfqIMjFCZdzensj4D8
X-Gm-Gg: AZFdTZfMGNflVQna/OjR1BQ1tMMZzdwyUs83R6NzsGxdSGN0o1X6UjBvEzOJ7KEf5ko
	R16UiuPjX8kZq/B4Ik9pSoB8DEt5FfcUVzEIRjBwTLdJjIIHNFYw4BlhAG98C86a0M+SjYj2YE6
	WYRfvqOhaFpQ0m7fcO8ery7qpxk3bLKQVZ/vzfTUWlTckWPMyHSbXDlpTzh4ig0paWp9+1UbJw4
	I2GlCY0ghCW16ky45AYHdW/V4XqOuTQ6qUJzfCRFn24wla5ul3Obl0cuY/XyuUPKriKaX38Us+p
	1mq6U2G3zdTjm2JewqMXudY/S6zU5H/OVMw06Me0CtgVX8nktjLbClQB7ijwqSif0sNXtERdD2B
	57xgXZC1rgCysvW0HIs4ov3kCF6fFwPg9CO6Tx1Zyfzc6Sw78ZPXh6s9QadIltSK8BIwxzaPClu
	zftdMTrosjtWVU5jxhp9F3hzVqGrA2m8tHSrd414duXA+W
X-Received: by 2002:a05:600c:a15:b0:4b6:267a:dd6e with SMTP id
 5b1f17b1804b1-4bb88938a62mr676919975e9.28.1796042036067; Mon, 30 Nov 2026
 04:33:56 -0800 (PST)
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com> <20261130114313.GA41778@robin.jannau.net>
In-Reply-To: <20261130114313.GA41778@robin.jannau.net>
From: Alice Ryhl <aliceryhl@google.com>
Date: Mon, 30 Nov 2026 13:33:43 +0100
X-Gm-Features: Aa3M54p0Izt7lOhV8gqaNu8XvTZkmer9kHRxe9COyxEWLhGaKz46bHkeC1qR9tA
Message-ID: <CAH5fLgjHcJX1iOEYC4_7nnvxe=cMHhas_CpFq7D9RGTrYcqX5A@mail.gmail.com>
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl handlers
To: Janne Grunau <j@jannau.net>
Cc: Danilo Krummrich <dakr@kernel.org>, Daniel Almeida <daniel.almeida@collabora.com>, 
	Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>, Gary Guo <gary@garyguo.net>, 
	=?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>, 
	Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>, 
	Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>, 
	Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?= <work@onurozkan.dev>, 
	nova-gpu@lists.linux.dev, dri-devel@lists.freedesktop.org, 
	linux-kernel@vger.kernel.org, rust-for-linux@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 12:43=E2=80=AFPM Janne Grunau <j@jannau.net> wrote:
>
> On Mon, Nov 30, 2026 at 10:17:44AM +0000, Alice Ryhl wrote:
> > Currently drm ioctl handlers return a Result<u32> where errors are
> > translated to negative numbers and values are converted to a
> > non-negative i32. The values above i32::MAX are considered erroronous
> > and mapped to -ERANGE.
> >
> > While teaching the Rust for Linux course, we ended up discussing the
> > above after a student found it confusing and asked about this return
> > value. Of course, the students knew that the C side returns a signed
> > integer, so it's not clear what values about i32::MAX would mean.
> >
> > Based on this discussion, I'm suggesting here that we change the return
> > value to Result<i32>. This means that there are two ways of returning a
> > negative value to userspace (either Err(err) or Ok(-x)), and that
> > userspace cannot distinguish whether the driver did one or the other.
>
> I'd argue that userspace is not the main problem but allowing more
> sutle variants of `Ok(EINVAL.to_errno())` in the driver may hide bugs.
> I'm not sure what happens if the the ioctl returns a random negative
> number and not a defined error. If that ends up in userspace's errno it
> is probably confusing as well.
>
> Would be using `Bounded::<u32, 31>` as return value an option? Do we
> even have DRM ioctls that return a different value than `0` on success?
> If not and we don't foresee ever adding them we could simplify the
> return value to a plain Result.

I don't think that's a good idea. Too inconvenient for the common case.

Alice
