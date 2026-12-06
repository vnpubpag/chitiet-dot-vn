<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="ttpluc" select="HSoThueDTu/HSoKhaiThue/PLuc"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:variable name="ttchunghddt" select="TKhai/DLTKhai/TTChung"/><xsl:param name="kyKKhaihddt" select="$ttchunghddt/KTThue"/><xsl:param name="kieuKyhddt" select="$ttchunghddt/LKTThue"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
		<xsl:param name="ghiChuPL1_"/>
		<tr>
			<td class="align-c" colspan="3" style="width:80%">
				<b>PHỤ LỤC</b>
			</td>
			<td style="width:15%" rowSpan="2">
				<div class="bieu_mau_div">
					<div>Mẫu số: <b>
							<xsl:value-of select="$mauTKhai_"/>
						</b>
						<br/>(<i>
							<xsl:value-of select="$moTaBieuMau_"/>
						</i>)
                    </div>
				</div>
			</td>
		</tr>
		<tr>
			<td class="bketitle" colspan="3">
				<b>
					<xsl:value-of select="$tenPL_"/>
				</b>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL_"/>
				</i>
			</td>
		</tr>
		<tr>
			<td class="align-c" colspan="3">
				<i>
					<xsl:value-of select="$ghiChuPL1_"/>
				</i>
			</td>
		</tr>
	</xsl:template><xsl:template name="tkhaiHeader_PL_02_1_PHLPNG_TT80">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="tKhai"/>
		<xsl:param name="tenPL"/>
		<xsl:param name="ghiChuPL"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguPhuLuc">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="tenPL_" select="$tenPL"/>
					<xsl:with-param name="ghiChuPL_" select="$ghiChuPL"/>
				</xsl:call-template>
				<tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3">
									<b>[02] Người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
								</td>
							</tr>
							<tr>
								<td colspan="3">
									<b>[03]</b> Mã số thuế: 
									<xsl:value-of select="$ttkthue/NNT/mst"/>
								</td>
							</tr>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_TT80">
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về số liệu đã khai./.</span>
	<div class="footer_div">
		<table>
			<tr>
				<td width="25%">
					<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
				<td colspan="1" width="30%"/>
				<td width="35%" class="align-c">
				<br/>
				<i>Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/TKhaiThue/ngayKy,'yyyy')"/></i>
				</td>
				
			</tr>
			<tr>
				
				<td width="20%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="20%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> (Chữ ký, ghi rõ họ tên; chức vụ và đóng dấu (nếu có)/Ký điện tử)</i>
					</td>
				</xsl:if>
				<xsl:if test="not($kskthue/TKhaiThue/ngayKy)">
					<td width="35%" style="text-align:center"/>
				</xsl:if>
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
	    <xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 80/2021/TT-BTC ngày 29 tháng 9 năm 2021 của Bộ trưởng Bộ Tài chính'"/>
		<xsl:variable name="ghiChuPL" select="''"/>
	  <!-- Phụ lục 02-1/PHLNG TT80 -->
		<xsl:if test="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_02_1_PHLPNG"/>	
		<xsl:variable name="pl02_1" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_02_1_PHLPNG"/>
		<xsl:call-template name="tkhaiHeader_PL_02_1_PHLPNG_TT80">
			<xsl:with-param name="mauTKhai" select="'02-1/PHLPNG'"/>
			<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
			<xsl:with-param name="tenPL" select="'BẢNG KÊ PHÍ, LỆ PHÍ VÀ CÁC KHOẢN THU KHÁC PHẢI NỘP THEO TỪNG CƠ QUAN ĐẠI DIỆN NƯỚC CỘNG HÒA XÃ HỘI CHỦ NGHĨA VIỆT NAM Ở NƯỚC NGOÀI THỰC HIỆN THU'"/>
			<xsl:with-param name="ghiChuPL" select="' (Kèm theo tờ khai quyết toán phí, lệ phí và các khoản thu khác mẫu số 02/PHLPNG)'"/>
		</xsl:call-template>

		<div class="ndungtkhai_div">
            <table>		
			
			<tr>
				<td>
					<table class="tkhai_table">
							<thead>
							 <tr class="tkhaiheader"> 
							  <td class="align-c">STT</td>
							  <td class="align-c">Tên cơ quan đại diện Việt Nam ở nước ngoài</td>
							  <td class="align-c">Loại phí, lệ phí và các khoản thu khác</td>							      
							  <td class="align-c">Đơn vị tiền</td>
							  <td class="align-c">Số tiền thu được</td>
							  <td class="align-c">Tỷ lệ trích để lại theo chế độ (%)</td>
							  <td class="align-c">Số tiền trích để lại theo chế độ</td>
							  <td class="align-c">Số tiền phải nộp NSNN</td>
							  <td class="align-c">Ghi chú</td>							  
							</tr>
							  
							  <td class="align-c">(1)</td>          
							  <td class="align-c">(2)</td>
							  <td class="align-c">(3)</td>
							  <td class="align-c">(4)</td>
							  <td class="align-c">(5)</td>
							  <td class="align-c">(6)</td>
							  <td class="align-c">(7)=(5)x(6)</td>
							  <td class="align-c">(8)=(5)–(7)</td>
							  <td class="align-c">(9)</td>							  
							   
							</thead>
							 <xsl:for-each select="$pl02_1/NoiDungBang">
									<xsl:variable name="currentRows" select="position()"/>
							  <tr>
							   <td class="align-c"><xsl:value-of select="$currentRows"/></td>
							   <td class="align-l"><xsl:value-of select="ten_CQDaiDien"/></td>
							   <td class="align-l"><xsl:value-of select="loai_khoanThu"/></td>							  
							   <td class="align-c"><xsl:value-of select="ma_DVTien"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienThuDuoc)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tyLe)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienTrichDeLai)"/></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(soTienPhaiNop)"/></td>
							   <td class="align-r"><xsl:value-of select="ghiChu"/></td>							   
							  </tr>
							  </xsl:for-each>
							  

							  
							  <xsl:for-each select="$pl02_1/TongCongTheoLoaiPhi">
									<xsl:variable name="currentRows" select="position()"/>
							  <tr>
							   <td colspan="2">
							   <i>Tổng cộng theo từng loại phí, lệ phí và các khoản thu khác</i></td>
							   <td class="align-c"><xsl:value-of select="ten_LoaiPhi"/></td>
							   <td class="align-c"><b><xsl:value-of select="ten_DonViTien"/></b></td>
							   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongCongSTThuDuoc)"/></td>
							   <td/>
							    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongCongSTTrichTheoCheDo)"/></td>
							    <td class="align-r"><xsl:value-of select="ihtkk:formatNumber(tongCongSTPhaiNop)"/></td>								
							  <td/>
							  </tr>
							  </xsl:for-each>	
							  
							  <xsl:for-each select="$pl02_1/TongCongTheoLoaiTien">
									<xsl:variable name="currentRows" select="position()"/>
							  <tr>
							   <td colspan="3">
							   <b>Tổng cộng</b></td>							  
							   <td class="align-c"><b><xsl:value-of select="ten_DonViTien"/></b></td>
							   <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tongCongSTThuDuoc)"/></b></td>
							   <td/>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tongCongSTTrichTheoCheDo)"/></b></td>
							    <td class="align-r"><b><xsl:value-of select="ihtkk:formatNumber(tongCongSTPhaiNop)"/></b></td>								
							  <td/>
							  </tr>
							  </xsl:for-each>	
							  
							 </table>
</td>
								   </tr>
													 
									</table>

		</div>
		<table style="page-break-inside: avoid;width:100%">
			<tr>
				<td>		  
					<div class="ghichu">   
						<xsl:call-template name="tkhaiFooter_TT80"/>
					</div>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>