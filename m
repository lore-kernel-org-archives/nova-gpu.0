Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796054653;
	b=oegT/F2ehD75j7zxUiEnDqsG6IbqFBJ9r0D07vEWQe0SOQgOQCyv+CBBDHP0hWhSvbBL
	 be5QoNMajkvEhJ+8tHtlNEKvSwXHVoJPaK2SWVn69QALfdk0dSRuoAcCmLEQQOv2+JXoY
	 3r7iDoTM1U2dc4UNxk9K7extU7Xy2X7BkOxYXJNv3CrbMUXyH0n+62p9hjWXPWR4aIIEV
	 kPQCQnEbL6+1lV3cf9BUdsj2Ro+MQpMiaBi+29i2Nter8oFEnoi8gadJOF+Tl3/9cSsFR
	 oU19IMAz9Inq9WI0zd07LqjbFnYxBpn3C+qI4iYoZFe9XaAF1SN0xK9Cocan8i3zaWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054653;
	h=Received:DKIM-Signature:Received:Received:X-ME-Sender:X-ME-Received:
	 X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:Message-ID:Date:
	 MIME-Version:User-Agent:Subject:To:Cc:References:From:
	 Content-Language:In-Reply-To:Content-Type:Content-Transfer-Encoding;
	bh=bH4zdW1Q0oc1nKF8sCbANjZ6w9t1BZKnu2hQDEmcLWo=;
	b=azdJMzfH9TkEyfTlDlBR+oALxP9EkwSP009F6L+6yzq70bGWhYFoYcsUjzI2Ro5IVa+F
	 zq7Wx2m35VQIlDT/SCdDGz9c4lC5u92lssCfMZBH9pb5Yrkr3RPyxKnMDaklfULpK3rfg
	 ZdzF+T5aDMchuWILmAhIzax4C9cQAL5XIdtKtCItUCReC/cqRQncIRYNBjQJb82bL5Oga
	 6VzIaBYOGeNWdCgsmKyuNJTU5NQlPVdkKxVPTtSxqi328SeyByHGX+aN3Se3b8Rj5xZzd
	 yNt59Z0tjFSF7nA02HvmmgVXbuE+KRMnLjWFMwmnCwaPjtnwerjvuAMJZf6RSKYSYWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gz2eCXZE;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3E66F606A327
	for <nova-gpu@lists.linux.dev>; Mon, 30 Nov 2026 16:04:13 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gz2eCXZE
Received: by smtp.kernel.org (Postfix) with ESMTPSA id F11291F00898;
	Mon, 30 Nov 2026 16:04:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796054653;
	bh=bH4zdW1Q0oc1nKF8sCbANjZ6w9t1BZKnu2hQDEmcLWo=;
	h=Date:Subject:To:Cc:References:From:In-Reply-To;
	b=gz2eCXZEYAuEPvF4dIldxiyg5pyPN4l1HS71h45IOJ5cSQRH7yU7hVT/c/IuX3Kd6
	 202FLbDYp/ZZ0wrFhv0tTEJkLe5e9E2KjDIwV3MGpPr/UL7HOt3OmB7LaglxS+tyXf
	 xFe0Ye2Elx0d2kt+KxP9RRgkbhTodD36VH2kozTd0Yibvz6RJSVBdjxf9qthT7rVfG
	 pm5Gur+5+ZNRrPFr2wi69Ckb/xx66v0GO3lrH8t5V8fdnXQjSU/PaU4kU23LCKlF61
	 2hSnmIAQjNm+FFUuJb1E8oxxW/L5JglbDSDD1EWfHOE0BYPaeAo1u3ejMXElLwGSaB
	 I2MEIWif0OZvw==
Received: from ams-compute-02.internal (ams-compute-02.internal [10.64.2.62])
	by mailfauth.ams.internal (Postfix) with ESMTP id 7F0E9198003A;
	Mon, 30 Nov 2026 11:04:10 -0500 (EST)
Received: from ams-frontend-01 ([10.64.2.36])
  by ams-compute-02.internal (MEProxy); Mon, 30 Nov 2026 11:04:10 -0500
X-ME-Sender: <xms:ep4Na6owCnkUVneNk1HUGAxGw1S0kv9QLEVc1lw4SONW3F0Q3jnx_Q>
    <xme:ep4Na-KTZkTVvmrZuFa829tWg9PvBEtJ4xvZo07mPGlXPw6mzPhOUog0G-O7C0yQm
    vjcWxn8Jg-Q3cVzqEYMB6Wv7bKe8RiAp8NS-2GqbuY4nwIpSWPnB8k>
X-ME-Received: <xmr:ep4Na3ia_PqZ9J6Vi31q9wKm1iTHX4AFS351dBxfp0vnjy_eDNqGs4uu6pWyhslPE8qP>
X-ME-Proxy-Cause: dmFkZTFtZbVKawsmWIXjC2mBScwa1noOYCyok/DosJXf/2U/JD437MdKBDlc+Cqr2e2osV
    EfOlYYO0qrWyzu+df2vjciCABKBuBzJbVuD6LXn1RC4zz5pbmIlelgNrJg6SZP+uSE4jyO
    8ZipJRbSjOtbq5jPnKD+pklhaZcRsR1LZoXP6kBr7S+8/zlsqdXnUgr7iZvgDTP2ZuK+Qp
    WxqVNVOcuioSwgFr0WMnkqYd+v2eUZOVDnCloTweMroCS/g9fOjv24J+UmIWkNkn+ZZzzJ
    Q8rV/miVZRG02Fxz5elbXA7oeZsq7n3bHqeMnQYwOTLJcyLdUV9d0j4loehgCpxufb8FIG
    hFt8Ydt3iSNkH2QTCpz+lDReAp420sfXWIOjAhe35vF3S6a8O7UPvDLkX3cC3Z6dh4hABI
    bymuFk0+eVYfGdBzfCH+YmtAmIaEYe12s1OX+hNun9C6giWzb0PzWbZfGJ9w/RH7YbRI5j
    CKbKEOpkHgOtmIYITOEiuNyU8vz2ywosR1WvEdMQNKnkVV4MGBkg9vSB1XhJKnPz3NB1VM
    rBXb0KwDTBej/my6sfeXl4QlRx8HOdBGCCqByzBqtClLiX+tCBV5MCRxbSfThvfRvyKhi7
    KpEeyyUzXW9j8GZdjxN9bI5jxJiNziMAUnV5YD3gdBNpjz4xI7mNuWvF2Xyg
X-ME-Proxy: <xmx:ep4Na39UrOKgjSLOD_RNFemD-4shzKHrmfFfFykGHfQC-2MB2rvX6g>
    <xmx:ep4Na7rKVGJUKM1DrMUG0ui_QJHo3_Z1gjsWNJlppprTuI6jxotWdQ>
    <xmx:ep4Na8N2W1GQFVh5IbhV3KXtQAfx_oQxhB9nWpBN0tuXLWpe9dDW3g>
    <xmx:ep4Na54gTHvT8c7o5hsWAYgnu4QDuHENrvJtilfj1DGiCXtxS-8c8g>
    <xmx:ep4Na4UpT6yYNnRE-c_i2ZMzZrWKb8MoAaryQZhcMvKe0N90DOwfviWy>
Feedback-ID: i78584a88:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 30 Nov 2026 11:04:06 -0500 (EST)
Message-ID: <f907a15f-0c88-4c5a-80e8-c11ee90557ac@kernel.org>
Date: Mon, 30 Nov 2026 17:04:06 +0100
X-Mailing-List: nova-gpu@lists.linux.dev
List-Id: <nova-gpu.lists.linux.dev>
List-Post: <mailto:nova-gpu@lists.linux.dev>
List-Help: <mailto:nova-gpu+help@lists.linux.dev>
List-Subscribe: <mailto:nova-gpu+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:nova-gpu+unsubscribe@lists.linux.dev>
List-Owner: <mailto:nova-gpu+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [PATCH 1/2] rust: drm: ioctl: return Result<i32> from ioctl
 handlers
To: Gary Guo <gary@garyguo.net>
Cc: Janne Grunau <j@jannau.net>, Alice Ryhl <aliceryhl@google.com>,
 Miguel Ojeda <miguel.ojeda.sandonis@gmail.com>,
 Daniel Almeida <daniel.almeida@collabora.com>,
 Miguel Ojeda <ojeda@kernel.org>, Boqun Feng <boqun@kernel.org>,
 =?UTF-8?Q?Bj=C3=B6rn_Roy_Baron?= <bjorn3_gh@protonmail.com>,
 Benno Lossin <lossin@kernel.org>, Andreas Hindborg <a.hindborg@kernel.org>,
 Trevor Gross <tmgross@umich.edu>, Tamir Duberstein <tamird@kernel.org>,
 Alexandre Courbot <acourbot@nvidia.com>, =?UTF-8?Q?Onur_=C3=96zkan?=
 <work@onurozkan.dev>, nova-gpu@lists.linux.dev,
 dri-devel@lists.freedesktop.org, linux-kernel@vger.kernel.org,
 rust-for-linux@vger.kernel.org
References: <20261130-drm-ioctl-return-i32-v1-0-2134e8274300@google.com>
 <20261130-drm-ioctl-return-i32-v1-1-2134e8274300@google.com>
 <CANiq72nJPNHpvJtYXHdiRnNRF_NE0hVOcfwyyP7W1UhwHdhh7w@mail.gmail.com>
 <CAH5fLgjSH9nB7G-90HW97K-J0KuwSa6XpP0tVq67czNbYeCQnQ@mail.gmail.com>
 <20261130141927.GC41778@robin.jannau.net>
 <DN8NMBGU6CQC.2YBONZV859BTY@garyguo.net>
From: Danilo Krummrich <dakr@kernel.org>
Content-Language: en-US
In-Reply-To: <DN8NMBGU6CQC.2YBONZV859BTY@garyguo.net>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit

On 11/30/26 4:35 PM, Gary Guo wrote:
> I asked a clanker to search for the codebase (and I verified), and there're a
> few ioctls that return non-zero on success:
> 
> - DRM_IOCTL_I915_PERF_OPEN -- returning a file descriptor
> - DRM_IOCTL_I915_PERF_ADD_CONFIG -- returning a OA config ID
> - DRM_IOCTL_XE_OBSERVATION -- returning FD or OA config ID
> - DRM_IOCTL_MSM_PERFCNTR_CONFIG -- returning a FD
> 
> All of them are driver-specific ioctls and according to the clanker none of the
> core ioctls return non-zero on success (unverified). 
> 
> I think we can define a trait for allowed return values perhaps? Initially just
> implement it for () which converts to 0, and we can add more when it's needed in
> the future.
I think we should keep it simple and just return Result for now; it seems unlikely
we ever need something else.
