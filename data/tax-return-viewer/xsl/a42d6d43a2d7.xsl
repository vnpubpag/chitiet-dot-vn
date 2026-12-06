<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
 <xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:80%;text-align:center">
				<b>CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM<br/>Độc lập-Tự do-Hạnh phúc</b>
				<br/>-------------------------
            </td>
			<td style="width:17% ; vertical-align: top;" rowSpan="5" align="top">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>
						<span class="mtatentkhai" style="font-size:9pt">(<xsl:value-of select="$moTaBieuMau_"/>) </span>
					</div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="tentkhai">
				<xsl:value-of select="translate($ttkthue_/TKhaiThue/tenTKhai,$smallcase,$uppercase)"/>
			</td>
		</tr>
		<tr>
			<td class="mtatentkhai">
				<div style="width:80% ">
					<xsl:value-of select="$ghuchuTK_"/>
				</div>
			</td>
			<td/>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_NoHeader">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01_DNKHT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<!-- <br/><span>&#160;&#160;Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./... </span> -->
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b/>
				</td>
				<td colspan="1" width="30%"/>
				<td width="30%" class="align-c">
				<br/>
				<i/>
				</td>
				
			</tr>
			<tr>
				
				<td width="25%">
					<br/> <br/>
				</td>
				<td colspan="1" width="25%">
				 <br/> <br/>
				</td>
				<td>
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c"/>
			</tr>
			<tr>
				
				<td width="25%"/>
				<td width="35%"/>
				<td colspan="1" width="30%" class="align-c">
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
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:call-template name="tkhaiHeader_NoHeader">
			<xsl:with-param name="mauTKhai" select="'01/ĐNKHT'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		</xsl:call-template>
		<div style="width:90%;padding-top: 6pt;text-align:center"><b>Kính gửi: </b><xsl:value-of select="$ttkthue/TKhaiThue/tenCQTNoiNop"/></div><br/>
		<div style="padding-top: 5pt">          Tên người nộp thuế: <xsl:value-of select="$ttkthue/NNT/tenNNT"/></div>
		<div style="padding-top: 5pt">          Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></div>
		<div style="padding-top: 5pt">1.Thông tin về khoản nộp thừa của người nộp thuế từ chối nhận lại:</div>
		
		<div class="ndungtkhai_div">
            <div class="content">
				<table class="tkhai_table">
					<tr>
						<td class="align-c"> <b>STT</b></td>
						<td class="align-c"><b>Số chứng từ nộp NSNN</b></td>
						<td class="align-c"><b>Ngày chứng từ nộp NSNN</b></td>
						<td class="align-c"><b>Chương</b></td>
						<td class="align-c"><b>Tiểu mục</b></td>
						<td class="align-c"><b>Tên cơ quan thu</b></td>
						<td class="align-c"><b>Loại tiền</b></td>
						<td class="align-c"><b>Số tiền thuế, tiền chậm nộp, tiền phạt phải nộp</b></td>
						<td class="align-c"><b>Số tiền thuế, tiền chậm nộp, tiền phạt đã nộp</b></td>
						<td class="align-c"><b>Số tiền thuế, tiền chậm nộp, tiền phạt nộp thừa</b></td>
					</tr>
					<xsl:for-each select="$tkchinh/TTin_KhoanNopThua/CTiet">
						<xsl:variable name="currentRows1" select="position()"/>																
						<tr>
							<td class="align-c"><xsl:value-of select="$currentRows1"/></td>							
							<td class="align-l"><xsl:value-of select="so_CTu"/></td>
							<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngay_CTu,'dd/mm/yyyy')"/></td>
							<td class="align-c"><xsl:value-of select="ma_Chuong"/></td>
							<td class="align-c"><xsl:value-of select="ten_TieuMuc"/></td>
							<td class="align-c"><xsl:value-of select="ten_CQThu"/></td>
							<td class="align-c"><xsl:value-of select="ma_Loai_Tien"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienPhaiNop)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienDaNop)"/></td>
							<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienNopThua)"/></td>
						</tr>														 
					</xsl:for-each>
					<xsl:for-each select="$tkchinh/TTin_KhoanNopThua/TongCong">
						<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c" colspan="7">
							   <b>Tổng cộng   <xsl:value-of select="Tong_Ma_Loai_Tien"/></b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tong_soTienPhaiNop)"/></b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tong_soTienDaNop)"/></b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tong_soTienNopThua)"/></b></td>
							</tr>
					</xsl:for-each>
					<!-- <tr>
						<td data-ix-endtag="1"/>
						<td colspan="5" class="align-l"><b>Tổng cộng:</b></td>
						<td class="align-c"><xsl:value-of select="$tkchinh/TTin_KhoanNopThua/TongCong/Tong_Ma_Loai_Tien"/></td>
						<b><td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TTin_KhoanNopThua/TongCong/tong_soTienPhaiNop)"/></td></b>
						<b><td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TTin_KhoanNopThua/TongCong/tong_soTienDaNop)"/></td></b>
						<b><td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/TTin_KhoanNopThua/TongCong/tong_soTienNopThua)"/></td></b>
					</tr> -->
				</table>
			</div>		
		</div><br/>	
		
		<div style="padding-top: 5pt">2. Lý do đề nghị từ chối nhận lại số tiền nộp thừa: <xsl:value-of select="$tkchinh/lyDoTuChoi"/></div>
	
		<div style="padding-top: 5pt">3. Thông tin, tài liệu gửi kèm (ghi rõ tên tài liệu, bản chính, bản sao):</div>
		
		<div><xsl:for-each select="$tkchinh/TLieu_DinhKem/CTiet">
				<xsl:variable name="currentRows1" select="position()"/>																
				<div style="padding-top: 5pt;text-align:justify">          (<xsl:value-of select="$currentRows1"/>) <xsl:value-of select="ten_TaiLieu"/></div>													 
			</xsl:for-each>
		</div>
	<xsl:call-template name="tkhaiFooter_01_DNKHT"/>
		<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>