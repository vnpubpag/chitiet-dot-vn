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
						<span class="mtatentkhai" style="font-size:9pt">(
                            <xsl:value-of select="$moTaBieuMau_"/>
                            ) </span>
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
	</xsl:template><xsl:template name="tkhaiHeader_TemRuou">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<xsl:param name="ttkthue_" select="$ttkthue"/>
		<xsl:param name="ghuchuTK_" select="$ghuchuTK"/>
		<div class="header_div">

			<table style="width:100%;">
					<xsl:call-template name="BieuNguDatNuoc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template> 
				<br/>
				<br/>
				<tr>
					<td/>
				</tr>
				<tr>
					<td/>
				</tr>
				<tr>
					<td>                  Kính gửi: <xsl:value-of select="$tkchinh/kinhGui"/>
					</td>
				</tr>
				<tr>
					<td>
						<table class="ttinnnt_table">
							<tr>
								<td>
									Tên tổ chức, cá nhân: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td>Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/></td>
							</tr>
							<tr>
								<td>Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/> 
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</div>
			</xsl:template>
 <xsl:template name="tkhaiFooter_TemRuou">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<div class="footer_div">
	<br/>

	<br/>
		<table>
		<tr>
			<td width="10%"/>
				<td width="40%" class="align-c"><b/></td>
				<td class="align-c"><i><xsl:value-of select="$tkchinh/diaDiem"/>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayBCao,'yyyy')"/></i></td>
		</tr>
			<tr>
			    <td width="10%"/>
				<td width="40%" class="align-c"><b>Người lập biểu </b></td>
				<td class="align-c"><b>NGƯỜI ĐẠI DIỆN THEO PHÁP LUẬT</b></td>
			</tr>
			<tr>
		      	<td width="10%"/>
				<td width="40%" class="align-c"><i>(Ký, ghi rõ họ tên): </i><br/> <br/></td>
				<td class="align-c"><i>(Ký, đóng dấu và ghi rõ họ, tên)</i></td>
			</tr>
			<tr> <td width="10%"/>
				<td class="align-c" width="40%"><xsl:value-of select="$tkchinh/nguoiLapBieu"/></td>
				<td class="align-c"><xsl:value-of select="$tkchinh/nguoiDaiDien"/></td>
			</tr>

		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 160/2013/TT-BTC ngày 14/11/2013 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_TemRuou">
		<xsl:with-param name="mauTKhai" select="'02'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		  
		<div class="ndungtkhai_div">
            <div class="content">
                      <table class="tkhai_table">
                        <tr>
							<td class="align-c"><b>STT</b></td>
							<td class="align-c"><b>Ký hiệu mẫu</b></td>
							<td class="align-c"><b>Tên tem rượu</b></td>
							<td class="align-c"><b>Ký hiệu</b></td>
							<td class="align-c"><b>Từ số</b></td>
							<td class="align-c"><b>Ðến số</b></td>
							<td class="align-c"><b>Số lượng</b></td>
							</tr>
							<tr>
							<td class="align-c"><i>(1)</i></td>
							<td class="align-c"><i>(2)</i></td>
							<td class="align-c"><i>(3)</i></td>
							<td class="align-c"><i>(4)</i></td>
							<td class="align-c"><i>(5)</i></td>
							<td class="align-c"><i>(6)</i></td>
							<td class="align-c"><i>(7)</i></td>
						</tr>
						<div>Phương pháp hủy tem rượu: <xsl:value-of select="$tkchinh/phuongPhapHuy"/></div>
						<div>Ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyTemRuou,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyTemRuou,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($tkchinh/ngayHuyTemRuou,'yyyy')"/>, <xsl:value-of select="$ttkthue/NNT/tenNNT"/> thông báo hủy tem rượu  như sau:</div>
				<xsl:for-each select="$tkchinh/BangKe/ChiTietBangKe">
							<xsl:variable name="currentRows" select="position()"/>
							<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								<td class="align-c"><xsl:value-of select="ct2"/></td>
								<td class="align-l"><xsl:value-of select="ct3"/></td>
								<td class="align-l"><xsl:value-of select="ct4"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct5)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct6)"/></td>
								<td class="align-r"><xsl:value-of select="ihtkk:formatNumber(ct7)"/></td>
							</tr>
						</xsl:for-each>
			</table>
		<table style="page-break-inside: avoid;width:100%"><br/>
		<tr>
		<div>Đơn vị cam kết: Việc khai báo trên là đúng sự thật, nếu phát hiện khai sai đơn vị xin chịu trách nhiệm trước pháp luật./.</div>

		<td>	  
        <xsl:call-template name="tkhaiFooter_TemRuou"/> 
		<div id="sigDiv"/>
		<div><i>(1) Cơ quan quản lý thuế trực tiếp quản lý tổ chức, cá nhân sản xuất rượu</i></div>
		</td>
		
		</tr>
		
		</table>	
		</div>	
		</div>
	</xsl:template>		
</xsl:stylesheet>