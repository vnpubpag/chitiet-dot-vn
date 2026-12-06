<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
	<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:template name="TBaoHangHeader">	
	<!--<xsl:param name="ngaylapTKhai" /> -->
	<table cellpadding="0" cellspacing="0" width="100%">
		<tbody>
			<tr>
				<td width="50%">
					<br/>
					<br/>
					<br/>
						<div style="padding-bottom:8px">
							<b>Tên doanh nghiệp:     </b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenNNT"/>
						</div>
						<div style="padding-bottom:8px">
							<b>Địa chỉ:     </b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/dchiNNT"/>
						</div>
						<div style="padding-bottom:8px">
							<b>Số:     </b><xsl:value-of select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/CONG_VAN/SO_CONGVAN"/>
						</div>
						<div style="padding-bottom:8px">
							Về việc thông báo giá bán ô tô, xe máy
						</div>
				</td>
				<td width="50%">
					<div align="center">
					<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>
					Độc lập - Tự do - Hạnh phúc</b><br/>
					_______________<br/>
					<div style="padding-top:5px"/>
					<i style="padding-left:145px"> <xsl:value-of select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT/tenTinhNNT"/>, ngày <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/ngayLapTKhai,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/ngayLapTKhai,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime(HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue/ngayLapTKhai,'yyyy')"/></i>
					</div>
				</td>
			</tr>
			</tbody>
			</table>
					<div style="padding-bottom:5px">
					<br/>
						<b style="padding-left: 95pt"> Kính gửi</b>
					</div>
					<div style="padding-bottom:5px">
					<span style="padding-left: 115pt">- CỤC THUẾ </span> <br/> 
					<span style="padding-left: 115pt">- Cục thuế các tỉnh, thành phố trực thuộc Trung ương </span>
						
					</div>
	
</xsl:template>
	<!--<xsl:include href="../include/TBaoLPTBFooter.xsl"/> -->
	
	<xsl:template match="/">
		<xsl:variable name="nnthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/NNT"/>
		<xsl:variable name="ctieuTKhaiChinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="row_ctiet" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh/DACDIEMTAISAN/ROW_CTIET"/>
		<xsl:call-template name="TBaoHangHeader">
		</xsl:call-template>
		<br/>
<div class="ndungtkhai_div">
	<div class="content">
		<table class="tkhai_table">
			<tbody>
				
				<tr class="header_tbhang" style="border:1">
					<td rowspan="2"><b>STT</b></td>
					<td rowspan="2"><b>Xuất xứ</b></td>
					<td colspan="2"><b>Giấy chứng nhận đăng kiểm</b></td>
					<td rowspan="2"><b>Loại phương tiện</b></td>
					<td rowspan="2"><b>Nhãn hiệu</b></td>
					<td rowspan="2"><b>Kiểu loại xe [Số loại hoặc Tên thương mại và Mã kiểu loại (đối với ô tô)]</b></td>
					<td rowspan="2"><b>Thể tích làm việc/ Công suất (cm3/ kW)</b></td>
					<td rowspan="2"><b>Số người cho phép chở (kể cả lái xe)</b></td>
					<td rowspan="2"><b>Trọng tải (Khối lượng hàng chuyên chở cho phép tham gia giao thông)(kg)(nếu có)</b></td>
					<td rowspan="2"><b>Nước sản xuất</b></td>
					<td rowspan="2"><b>Năm sản xuất</b></td>
					<td rowspan="2"><b>Tên phiên bản</b></td>
					<td rowspan="2"><b>Giá bán lẻ đã bao gồm thuế GTGT (VNĐ)</b></td>
					<td rowspan="2"><b>Thời điểm áp dụng(dd/mm/yyyy)</b></td>
					<td rowspan="2"><b>Ghi chú
						<br/>
						(nếu có)</b>
					</td>
				</tr>
				<tr class="header_tbhang">
					<td><b>Số Giấy CN</b></td>
					<td><b>Ngày cấp<br/>(dd/mm/yyyy)</b></td>
				</tr>
				<tr>
					<td>
						<i style="font-size: 12px">(1)</i>
					</td>
					<td>
						<i style="font-size: 12px">(2)</i>
					</td>
					<td>
						<i style="font-size: 12px">(3)</i>
					</td>
					<td>
						<i style="font-size: 12px">(4)</i>
					</td>
					<td>
						<i style="font-size: 12px">(5)</i>
					</td>
					<td>
						<i style="font-size: 12px">(6)</i>
					</td>
					<td>
						<i style="font-size: 12px">(7)</i>
					</td>
					<td>
						<i style="font-size: 12px">(8)</i>
					</td>
					<td>
						<i style="font-size: 12px">(9)</i>
					</td>
					<td>
						<i style="font-size: 12px">(10)</i>
					</td>
					<td>
						<i style="font-size: 12px">(11)</i>
					</td>
					<td>
						<i style="font-size: 12px">(12)</i>
					</td>
					<td>
						<i style="font-size: 12px">(13)</i>
					</td>
					<td>
						<i style="font-size: 12px">(14)</i>
					</td>
					<td>
						<i style="font-size: 12px">(15)</i>
					</td>
					<td>
						<i style="font-size: 12px">(16)</i>
					</td>
				</tr>
				<tr>
					<td colspan="16" align="left">
						<b>I. Xe đã có trong Bảng giá tính lệ phí trước bạ của Bộ Tài chính</b>
					</td>
				</tr>
				<xsl:for-each select="$row_ctiet">
				<xsl:if test="TT_PHUONGTIEN='T' or TT_PHUONGTIEN='S'">
				<xsl:if test="TINH_TRANG_XE='Y'">
					
						<tr>
							<td style="text-align: center">
								<xsl:value-of select="STT"/>
							</td>
							<td>
								<xsl:if test="MA_NUOC_SX !='VN'">Nhập khẩu</xsl:if>
								<xsl:if test="MA_NUOC_SX ='VN'">Lắp ráp trong nước</xsl:if>
								<!-- <xsl:if test="SO_GIAYCHUNGNHAN !='' and NGAY_CAP=''">Nhập khẩu</xsl:if>
								<xsl:if test="SO_GIAYCHUNGNHAN !='' and NGAY_CAP !=''">Lắp ráp trong nước</xsl:if> -->
							</td>
							<td>
								<xsl:value-of select="SO_GIAYCHUNGNHAN"/>
							</td>
							<td>
								<xsl:value-of select="NGAY_CAP"/>
							</td>
							<td>
								<xsl:value-of select="TEN_LOAI_PHUONGTIEN"/>
							</td>
							<td>
								<xsl:value-of select="TEN_NHANHIEU"/>
							</td>
							<td>
								<xsl:value-of select="TEN_KIEULOAIXE"/>
							</td>
							<td>
								<xsl:value-of select="THE_TICH"/>
							</td>
							<td>
								<xsl:value-of select="SO_CHO_NGOI"/>
							</td>
							<td>
								<xsl:value-of select="TRONG_TAI"/>
							</td>
							<td>
								<xsl:value-of select="TEN_NUOC_SX"/>
							</td>
							<td>
								<xsl:value-of select="NAM_SX"/>
							</td>
							<td>
								<xsl:value-of select="TEN_PHIENBAN"/>
							</td>
							<td>
								<xsl:value-of select="ihtkk:formatNumber(GIA_BAN_LE)"/>
							</td>
							<td>
								<xsl:value-of select="THOI_DIEM_AP_DUNG"/>
							</td>
							<td>
								<xsl:value-of select="GHI_CHU"/>
							</td>
						</tr>
					
				</xsl:if>
				</xsl:if>
				</xsl:for-each>
				<tr>
					<td colspan="16" align="left">
						<b>II. Xe chưa có trong Bảng giá tính lệ phí trước bạ của Bộ Tài chính</b>
					</td>
				</tr>
					
					<xsl:for-each select="$row_ctiet">
					<xsl:if test="TT_PHUONGTIEN='T' or TT_PHUONGTIEN='S'">
					<xsl:if test="TINH_TRANG_XE='N'">
						<tr>
							<td style="text-align: center">
								<xsl:value-of select="STT"/>
							</td>
							<td>
								<xsl:if test="MA_NUOC_SX !='VN'">Nhập khẩu</xsl:if>
								<xsl:if test="MA_NUOC_SX ='VN'">Lắp ráp trong nước</xsl:if>
								<!-- <xsl:if test="SO_GIAYCHUNGNHAN !='' and NGAY_CAP=''">Nhập khẩu</xsl:if>
								<xsl:if test="SO_GIAYCHUNGNHAN !='' and NGAY_CAP !=''">Lắp ráp trong nước</xsl:if> -->
							</td>
							<td>
								<xsl:value-of select="SO_GIAYCHUNGNHAN"/>
							</td>
							<td>
								<xsl:value-of select="NGAY_CAP"/>
							</td>
							<td>
								<xsl:value-of select="TEN_LOAI_PHUONGTIEN"/>
							</td>
							<td>
								<xsl:value-of select="TEN_NHANHIEU"/>
							</td>
							<td>
								<xsl:value-of select="TEN_KIEULOAIXE"/>
							</td>
							<td>
								<xsl:value-of select="THE_TICH"/>
							</td>
							<td>
								<xsl:value-of select="SO_CHO_NGOI"/>
							</td>
							<td>
								<xsl:value-of select="TRONG_TAI"/>
							</td>
							<td>
								<xsl:value-of select="TEN_NUOC_SX"/>
							</td>
							<td>
								<xsl:value-of select="NAM_SX"/>
							</td>
							<td>
								<xsl:value-of select="TEN_PHIENBAN"/>
							</td>
							<td>
								<xsl:value-of select="ihtkk:formatNumber(GIA_BAN_LE)"/>
							</td>
							<td>
								<xsl:value-of select="THOI_DIEM_AP_DUNG"/>
							</td>
							<td>
								<xsl:value-of select="GHI_CHU"/>
							</td>
						</tr>
					
				</xsl:if>
				</xsl:if>
				</xsl:for-each>
			</tbody>
		</table>
	</div>
</div>	
		
		
		<div style="padding-top:10px">Số điện thoại:
			<xsl:value-of select="$nnthue/dthoaiNNT"/>
		</div>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>
</xsl:stylesheet>