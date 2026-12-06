<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠ'"/><xsl:template name="tkhaiHeader-TT372010">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<xsl:param name="ttkthue_" select="$ttkthue"/>
		<xsl:param name="ghuchuTK_" select="$ghuchuTK"/>
		<div class="header_div">
			<table style="width:100%;">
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
				<tr>
					<td class="align-c">
						<b/> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td>
						
		<tr>
			<td class="align-c"><i>(Ban hành kèm theo Thông tư số 37/2010/TT-BTC ngày 18/3/2010 của Bộ Tài chính)</i></td>
		</tr>
		<br/>
						<table class="ttinnnt_table">
							<tr>
								<td>
									<b>Tổ chức chi trả thu nhập: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
									</b>
								</td>
							</tr>
							<tr>
								<td>
									<b>Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
									</b>
								</td>
							</tr>
							<tr>
								<td>
									<b>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/> - <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
									</b>
								</td>
							</tr>
							<tr>
								<td>
									<b>Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
									</b>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter-TT372010">
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		
        <table width="100%">
	        <colgroup>
				<col width="50%"/>
				<col width="50%"/>
				
			</colgroup>
	           	<tr>
					
					<td/>
					<td class="align-c"><b>ĐẠI DIỆN TỔ CHỨC CHI TRẢ THU NHẬP</b></td>
				</tr>
				<tr>
	              
	                <td/>					
					<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ tên)</i>
					</td>
				</tr>
				<tr>
                  
	                <td/>						
					<td class="align-c">
				
					<xsl:value-of select="$tkchinh/nguoiDaiDien"/></td>
				</tr>
		</table>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 37/2010/TT-BTC ngày 18/3/2010 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-TT372010">
		<xsl:with-param name="mauTKhai" select="''"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c" rowspan="2"><b>SỐ TT</b></td>
							<td class="align-c" rowspan="2"><b>KÝ HIỆU CHỨNG TỪ</b></td>
							<td class="align-c" colspan="2"><b>SỐ CHỨNG TỪ</b></td>
							<td class="align-c" rowspan="2"><b>HỌ VÀ TÊN NGƯỜI BỊ KHẤU TRỪ THUẾ</b></td>
							<td class="align-c" rowspan="2"><b>MÃ SỐ THUẾ (HOẶC SỐ CMND; SỐ HỘ CHIẾU)</b></td>
							<td class="align-c" rowspan="2"><b>SỐ TIỀN THUẾ</b></td>
							<td class="align-c" rowspan="2"><b>GHI CHÚ</b></td>
							</tr>
						<tr>
						<td class="align-c"><b>Số</b></td>
							<td class="align-c"><b>Ngày tháng năm</b></td>
						</tr>
				<xsl:for-each select="$tkchinh/ChungTu/ChiTiet">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="kyHieuCTu"/></td>
								<td class="align-l"><xsl:value-of select="soCTu"/></td>
								<td class="align-c"><xsl:value-of select="ihtkk:stringDatetime(ngayCTu, 'dd/mm/yyyy')"/></td>
								<td class="align-l"><xsl:value-of select="hoVaTen"/></td>
								<td class="align-c"><xsl:value-of select="mst_CMT_HoChieu"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienThue)"/></td>
	         					<td class="align-l"><xsl:value-of select="ghiChu"/></td>
							</tr>
						</xsl:for-each>
			</table>
		<br/><div>Tổng cộng số tiền thuế đã cấp chứng từ khấu trừ thuế: <xsl:value-of select="ihtkk:formatNumber($tkchinh/ChungTu/tongSoTienThue)"/></div>
		<div>(Bằng chữ: <xsl:value-of select="ihtkk:DocTienBangChu($tkchinh/ChungTu/tongSoTienThue)"/>)</div>
		<table style="page-break-inside: avoid;width:100%">
		<tr>
		<td>	  
        <xsl:call-template name="tkhaiFooter-TT372010"/> 
		<div id="sigDiv"/>
		</td>
		</tr>
		</table>	
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>