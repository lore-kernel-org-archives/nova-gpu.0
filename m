Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796387669;
	b=I6eKdfy9D9nWZw7Clf1xpAE561mkmYnoT6e6p/RrX4tbXBkYsLqWMfKq09sqe2ZdR/9B
	 eKqOH3/lXSe00Szd9lAkOlesat+Uj+51xAKByiCpmvvunbyvx6JJ81UR6Bptjy1byyLjp
	 EEsvEvlcfOcfBoUOHd3+fB/30tvGnGz6WX96ETAjRLwWeOoEQM4+B9HWUHZAqJ2oGJauu
	 fQdsG23t5wE9llKFflzkmBlezHV7GbwffBHOBsfwmbjQZGFGHpnUOl6ZOYAdi82dS0mtE
	 HXhmyFhbfci0MRFBmsGTG6lPFdMFGcsFnytC2IcqUb3BA5nIrnZqD1PaQqcGRm6JPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796387669;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:X-Patch-Reply:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=NVuNC581LCBpNdHEh3tLOMXvy4glbkngHWhDBPYoX0w=;
	b=2gF4iwXo/7FCfifz6GBb8Tc3FaMkZj4zrvGqzd5BrZcMtjsoUFm8KsRHknKHCfXLZb0Z
	 466KTZGHwrgXI4RsIpTUvTClGlSjatoP7VfLbkZEOVitjugnqJRBuGX00tiJhKf2RlSk5
	 yov0wcmCwCGM3DVxUogpQNH51IxqDR/gMkbJdoKs1Mjb8pWUDpyxG9jmTteBqqpBQG09g
	 sBQ3hzEOVU9lJHaJxXMlWrBDYA1+NDM5uV//aJHY1IFfxxJPY9HlLVlImOclxNN/j8dDi
	 2Xq+y0tpOG3GxhRpFaCTefGFD4zfMmAKxTNNlGmjfCMh4iZWTtapftAe8uUivQVrzPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBLR3WoI;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28572606A322
	for <nova-gpu@lists.linux.dev>; Fri,  4 Dec 2026 12:34:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cBLR3WoI
Received: by smtp.kernel.org (Postfix) with ESMTPSA id EBFC81F000C2;
	Fri,  4 Dec 2026 12:34:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796387669;
	bh=NVuNC581LCBpNdHEh3tLOMXvy4glbkngHWhDBPYoX0w=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=cBLR3WoIlFMNWefWd9R9Q89h1xO0Lad4xg+ZTKb1gvs4kQuAzaDoPl3oGdiMgduC9
	 5dWQGuF+rysFmqgSt4Nf5XygYO7ZriZ87a0nP78Uka+TUR9BvIWQYGfLQrBUEmgflq
	 0WlO7EiVdRW1RqhwMgCiunw98p6rRb2cXbW1ocSFptdPWO0Hh8ZTFDcT9T0mkJpLho
	 v8+eRJmu5by9JYTBPTeI35hMvrNkY4+/zJwlUWPbiMjKR08KFgk+Zu1aJACjG6AKzq
	 m3F9nttIMAsH44r5qrIHx9I3H+vOqHxSS2HUZMslxYur+mzOHDzxUQ/HkU1d7eWZ15
	 sH7oQsg4Af4QQ==
From: Danilo Krummrich <dakr@kernel.org>
To: Gary Guo <gary@kernel.org>
Cc: Danilo Krummrich <dakr@kernel.org>,
	Alice Ryhl <aliceryhl@google.com>,
	Alexandre Courbot <acourbot@nvidia.com>,
	David Airlie <airlied@gmail.com>,
	Simona Vetter <simona@ffwll.ch>,
	nova-gpu@lists.linux.dev,
	dri-devel@lists.freedesktop.org,
	Gary Guo <gary@garyguo.net>
Subject: Re: [PATCH] gpu: nova-core: migrate to `kernel::num::casts`
Date: Fri,  4 Dec 2026 13:34:24 +0100
Message-ID: <20261204123424.3195612-1-dakr@kernel.org>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
References: <20261130-dev-nova-num-v1-1-6f8e19907b9d@garyguo.net>
X-Patch-Reply: applied
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Mon, 30 Nov 2026 13:07:45 +0000, Gary Guo wrote:
> [PATCH] gpu: nova-core: migrate to `kernel::num::casts`

Applied, thanks!

  Branch: drm-rust-next
  Tree:   https://gitlab.freedesktop.org/drm/rust/kernel.git

[1/1] gpu: nova-core: migrate to `kernel::num::casts`
      commit: 5c731ac3cd30

The patch will appear in the next linux-next integration (typically within 24
hours on weekdays).

The patch is queued up for the upcoming merge window for the next major kernel
release.
