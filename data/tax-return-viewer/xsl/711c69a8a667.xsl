<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="tkhaiHeader_01_GHAN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<tr>
					<td style="width:75%;text-align:center"/>
					<td style="width:25% ; vertical-align: top;" align="top">
						<div class="bieu_mau_div">
							<div>Mẫu số: <b>
									<xsl:value-of select="$mauTKhai"/>
								</b>
								<br/>
								<span class="mtatentkhai" style="font-size:9pt"><xsl:value-of select="$moTaBieuMau"/></span>
							</div>
						</div>
					</td>
				</tr>
			</table><br/>
			<table>
				<tr>
					<td style="width:50%;text-align:center">
							<b><xsl:value-of select="$ttkthue/NNT/tenNNT"/></b>
							<br/>────────────<br/>
					</td>
					<td style="width:50%;text-align:center">
						<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
						<br/>────────────<br/>
					</td>
				</tr>
				<tr>
					<td style="width:50%;text-align:center">
						<xsl:if test="$tkchinh/SoDeNghiGiaHan">									
                            Số: <xsl:value-of select="$tkchinh/SoDeNghiGiaHan"/>
						</xsl:if>
						<br/>V/v đề nghị gia hạn nộp thuế
					</td>
					<td style="width:50%;text-align:center">
							<i>
								Ngày <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'dd')"/>								
                                tháng <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'mm')"/> năm 
                                <xsl:value-of select="ihtkk:stringDatetime($ttkthue/TKhaiThue/ngayKy,'yyyy')"/>
							</i>
					</td>
				</tr>
			</table>
		</div><br/>

	</xsl:template>
 <xsl:template name="tkhaiFooter_01_GHAN">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
		<span>          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> chịu trách nhiệm trước pháp luật về các thông tin nêu trên 
		và cam kết nộp đầy đủ số tiền thuế nợ được gia hạn sau khi hết thời hạn gia hạn nộp thuế./.</span>
		<br/>
		<div class="footer_div">
			<table>
				<tr>
					
					<td width="50%"/>
					<xsl:if test="$kskthue/TKhaiThue/ngayKy">
						<td width="50%" class="align-c">
						<b>NGƯỜI NỘP THUẾ hoặc<br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
						<br/>
						<i>Ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)</i>
						</td>
					</xsl:if>
					<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
						<td width="50%" style="text-align:center"/>
					</xsl:if>
				</tr>
				<tr>
					
					<td width="50%"/>
					<td width="50%" class="align-c">
					<br/>
					<br/>					
						<xsl:value-of select="$kskthue/TKhaiThue/nguoiKy"/>
					</td>
				</tr>
			</table>
			<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
		<xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'(Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính)'"/>
		<xsl:call-template name="tkhaiHeader_01_GHAN">
			<xsl:with-param name="mauTKhai" select="'01/GHAN'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
		
		<div style="width:90%;padding-top: 6pt;text-align:center">Kính gửi: <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		
		<div style="padding-top: 5pt">          Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
		
		<div style="padding-top: 5pt">          Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></div>
		
		<div style="padding-top: 5pt">          Địa chỉ nhận thông báo: <xsl:value-of select="$tkchinh/dia_ChiNhanTB"/></div>
		
		<div style="padding-top: 5pt">          Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
		          E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/></div>	
	    
		<div style="padding-top: 5pt">          Ngành nghề kinh doanh chính là: <xsl:value-of select="$tkchinh/NganhNgheKinhDoanh/ten_NganhNghe"/></div>
		
		<div style="padding-top: 5pt;text-align:justify">          Đề nghị <xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/> 
		gia hạn nộp thuế theo quy định tại Điều 24 Thông tư số 80/2021/TT-BTC ngày 29 tháng 09 năm 2021 của Bộ trưởng Bộ Tài chính, cụ thể như sau:</div>
		
		<div style="padding-top: 5pt;text-align:justify">          1. Lý do đề nghị gia hạn: <xsl:value-of select="$tkchinh/LyDoDeNghiGiaHan/ten_LyDo"/></div>
		
		<div style="padding-top: 5pt;text-align:justify">          2. Giá trị vật chất bị thiệt hại, các khoản được bồi thường, bảo hiểm (đối với trường hợp bất khả kháng); 
		chi phí thực hiện di dời và thiệt hại do phải di dời gây ra, các khoản được hỗ trợ, đền bù thiệt hạị (đối với trường hợp di dời cơ sở sản xuất, 
		kinh doanh): <xsl:value-of select="ihtkk:formatNumber($tkchinh/SoTienThietHaiDiDoi)"/></div>
		
		<div style="padding-top: 5pt">          3. Số thuế và thời gian đề nghị gia hạn:</div>
		
		<div class="ndungtkhai_div">
            <div class="content">
               <div class="align-r">Đơn vị tiền: Đồng Việt Nam</div>
				<table class="tkhai_table">
					<tr>
						<td rowspan="2" class="align-c"> <b>STT</b></td>
						<td rowspan="2" class="align-c"><b>Loại thuế đề nghị gia hạn</b></td>
						<td rowspan="2" class="align-c"><b>Tiểu mục</b></td>
						<td rowspan="2" class="align-c"><b>Số tiền</b></td>
						<td rowspan="2" class="align-c"><b>Thời hạn nộp theo quy định</b></td>
						<td colspan="2" class="align-c"><b>Thời gian đề nghị gia hạn</b></td>
					</tr>
					<tr>
						<td class="align-c"><b>Từ ngày</b></td>
						<td class="align-c"><b>Đến ngày</b></td>
					</tr>					
					<tr>
						<td class="align-c">(1)</td>
						<td class="align-c">(2)</td>
						<td class="align-c">(3)</td>
						<td class="align-c">(4)</td>
						<td class="align-c">(5)</td>
						<td class="align-c">(6)</td>
						<td class="align-c">(7)</td>
					</tr>
					
					<xsl:for-each select="$tkchinh/SoThueDeNghiGiaHan/CTietSoThueDeNghiGiaHan">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-j"><xsl:value-of select="ten_LoaiThue"/></td>
							<td class="align-c"><xsl:value-of select="ma_TieuMuc"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(so_TienDeNghi)"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thoi_HanNop,'dd/mm/yyyy')"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thoi_GianDeNghiTuNgay,'dd/mm/yyyy')"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(thoi_GianDeNghiDenNgay,'dd/mm/yyyy')"/></td>
						</tr>														 
					</xsl:for-each>
					<tr>
						<td/>
						<td colspan="2" class="align-l">Tổng cộng</td>
						<td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/SoThueDeNghiGiaHan/tong_SoTienDeNghi)"/></td>
						<td/>
						<td/>
						<td/>
					</tr>
				</table>
			</div>		
		</div><br/>	
	
		<div>          4. Tài liệu gửi kèm:</div>
		
		<div><xsl:for-each select="$tkchinh/TaiLieuGuiKem/TaiLieu">
				<xsl:variable name="currentRows1" select="position()"/>																
				<div style="padding-top: 5pt;text-align:justify">          (<xsl:value-of select="$currentRows1"/>) <xsl:value-of select="tenTaiLieu"/></div>													 
			</xsl:for-each>
		</div>
		
		<div style="padding-top: 5pt;text-align:justify">          <xsl:value-of select="$ttkthue/NNT/tenNNT"/> chịu trách nhiệm trước pháp luật về các thông tin nêu trên 
		và cam kết nộp đầy đủ số tiền thuế nợ được gia hạn sau khi hết thời hạn gia hạn nộp thuế./.</div>
		
		
	<xsl:call-template name="tkhaiFooter_01_GHAN"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>