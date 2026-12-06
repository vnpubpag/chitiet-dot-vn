<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguPhuLuc">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="tenPL_"/>
		<xsl:param name="ghiChuPL_"/>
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
	</xsl:template><xsl:template name="tkhaiHeader-pluc-02-1-BK-QTT-TNCN_TT92">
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
					<td class="align-c" colspan="3">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td colspan="3">
						<br/>
					</td>
				</tr>
				<tr>
					<td class="align-l">
						<b>[02] Tên người nộp thuế: </b>
						<xsl:value-of select="$ttkthue/NNT/tenNNT"/>
					</td>
					<!--style:height="25"-->
				</tr>
				<tr>
					<td class="align-l"><b>[03] </b>Mã số thuế: <xsl:value-of select="$ttkthue/NNT/mst"/>
					</td>
				</tr>
				
					<tr>
						<td colspan="3">
							 <b>[04]</b>Họ và tên vợ (chồng) nếu có:  <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_02_1_BK_QTT_TNCN/Header/ct04"/>
							
						</td>
					</tr>
					<tr>
						<td class="align-l">
							<b>[05]</b> Mã số thuế: <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_02_1_BK_QTT_TNCN/Header/ct05"/>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							<b>[06]</b> Số CMND/ Số hộ chiếu vợ (chồng): <xsl:value-of select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_02_1_BK_QTT_TNCN/Header/ct06"/></td>
					</tr>
					
					<tr>
						<td colspan="3">
							<br/>
							<b>[07] Tên đại lý thuế (nếu có): </b><xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
						</td>
					</tr>
					<tr>
						<td class="align-l">
							<b>[08]</b> Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
						</td>
					</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>

	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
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
				
				<td width="25%">
					Họ và tên: <br/> <br/>
					Chứng chỉ hành nghề số:
				</td>
				<td colspan="1" width="30%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
					 <br/> <br/>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
				<xsl:if test="$kskthue/TKhaiThue/ngayKy ">
					<td width="35%" class="align-c">
					<b>NGƯỜI NỘP THUẾ hoặc  <br/> ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ  </b>
					<br/>
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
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
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="PL" select="HSoThueDTu/HSoKhaiThue/PLuc/PLuc_02_1_BK_QTT_TNCN"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC ngày 6/11/2013 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader-pluc-02-1-BK-QTT-TNCN_TT92">
		<xsl:with-param name="mauTKhai" select="'02-1/BK-QTT-TNCN'"/>
		<xsl:with-param name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 92/2015/TT-BTC ngày 15/6/2015 của Bộ Tài chính'"/>
		<xsl:with-param name="ghuchuTK" select="'(Kèm theo tờ khai quyết toán thuế thu nhập cá nhân  mẫu số 02/QTT-TNCN )'"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">      
							<div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
                      <table class="tkhai_table">
							  <tr>
								<td colspan="25"><b>I. Người phụ thuộc đã có MST/CMND/Hộ chiếu</b></td>
							  </tr>
							  <tr>
								<td class="align-c" rowspan="2"><b>STT</b></td>
								<td class="align-c" colspan="2" rowspan="2"><b>Họ và tên</b></td>
								<td class="align-c" colspan="4" rowspan="2"><b>Ngày sinh</b></td>
								<td class="align-c" colspan="4" rowspan="2"><b>Mã số thuế</b></td>
								<td class="align-c" colspan="4" rowspan="2"><b>Quốc tịch</b></td>
								<td class="align-c" colspan="4" rowspan="2"><b>Số CMND/Hộ chiếu</b></td>
								<td class="align-c" colspan="2" rowspan="2"><b>Quan hệ với người nộp thuế</b></td>
								<td class="align-c" colspan="4"><b>Thời gian được tính giảm trừ trong năm</b></td>
							  </tr>
							  <tr>
										<td class="align-c" colspan="2"> Từ tháng</td>
										<td class="align-c" colspan="2"> Đến tháng</td>
									</tr>
							  <tr>
								<td class="align-c"><b>[09]</b></td>
								<td class="align-c" colspan="2"><b>[10]</b></td>
								<td class="align-c" colspan="4"><b>[11]</b></td>
								<td class="align-c" colspan="4"><b>[12]</b></td>
								<td class="align-c" colspan="4"><b>[13]</b></td>
								<td class="align-c" colspan="4"><b>[14]</b></td>
								<td class="align-c" colspan="2"><b>[15]</b></td>
								<td class="align-c" colspan="2"><b>[16]</b></td>
								<td class="align-c" colspan="2"><b>[17]</b></td>
								
								</tr>
									  <xsl:for-each select="$PL/NPTCoCMND_MST/CTiet">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								  <td colspan="2"><xsl:value-of select="ct10"/></td>
								  <td class="align-c" colspan="4"><xsl:value-of select="ihtkk:stringDatetime(ct11, 'dd/mm/yyyy')"/></td>
								  <td class="align-c" colspan="4"><xsl:value-of select="ct12"/></td>
								  <td colspan="4"><xsl:value-of select="ct13_ten"/></td>
								  <td colspan="4"><xsl:value-of select="ct14"/></td>
								  <td colspan="2"><xsl:value-of select="ct15_ten"/></td>
								  <td class="align-c" colspan="2"><xsl:value-of select="ct16"/></td>
								  <td class="align-c" colspan="2"><xsl:value-of select="ct17"/></td>
								</tr>
								</xsl:for-each>
							   
							  <tr>
								<td colspan="25"><b>II.	Người phụ thuộc chưa có MST/CMND/Hộ chiếu</b></td>
							  </tr>
							  <tr>
								<td rowspan="3" class="align-c"><b>STT</b></td>
								<td rowspan="3" colspan="2" align="c"><b>Họ và tên</b></td>
								<td colspan="14" class="align-c"><b>Thông tin trên giấy khai sinh</b></td>
								<td rowspan="3" colspan="2" class="align-c"><b>Quốc tịch</b></td>
								<td rowspan="3" colspan="2" class="align-c"><b>Quan hệ với người nộp thuế</b></td>
								<td rowspan="2" colspan="4" class="align-c"><b>Thời gian được tính giảm trừ trong năm</b></td>
							  </tr>
							  <tr>
								<td rowspan="2" colspan="2" class="align-c">Ngày sinh</td>
								<td rowspan="2" colspan="2" class="align-c">Số</td>
								<td rowspan="2" colspan="2" class="align-c">Quyển số</td>
								<td colspan="8" class="align-c">Nơi đăng ký</td>
							  </tr>
							  <tr>
								<td class="align-c" colspan="2">Quốc gia</td>
								<td class="align-c" colspan="2">Tỉnh/ Thành phố</td>
								<td class="align-c" colspan="2">Quận/ Huyện</td>
								<td class="align-c" colspan="2">Phường/ Xã</td>
								<td class="align-c" colspan="2">Từ tháng</td>
								<td class="align-c" colspan="2">Đến tháng</td>
							  </tr>
							  <tr>
								<td class="align-c"><b>[18]</b></td>
								<td class="align-c" colspan="2"><b>[19]</b></td>
								<td class="align-c" colspan="2"><b>[20]</b></td>    
								<td class="align-c"><b>[21]</b></td>
								<td class="align-c" colspan="3"><b>[22]</b></td>   
								<td class="align-c" colspan="2"><b>[23]</b></td>   
								<td class="align-c" colspan="2"><b>[24]</b></td> 
								<td class="align-c" colspan="2"><b>[25]</b></td>   
								<td class="align-c" colspan="2"><b>[26]</b></td>  
								<td class="align-c" colspan="2"><b>[27]</b></td>
								<td class="align-c" colspan="2"><b>[28]</b></td>
								<td class="align-c" colspan="2"><b>[29]</b></td>   
								<td class="align-c" colspan="2"><b>[30]</b></td>
							  </tr>
							
									   <xsl:for-each select="$PL/NPTChuaCoCMND_MST/CTiet">
												<xsl:variable name="currentRows" select="position()"/>
								<tr>
								<td class="align-c"><xsl:value-of select="$currentRows"/></td>
								   <td colspan="2"><xsl:value-of select="ct19"/></td>
								   <td class="align-c" colspan="2" width="13%"><xsl:value-of select="ihtkk:stringDatetime(ct20, 'dd/mm/yyyy')"/></td>
								  <td class="align-c"><xsl:value-of select="ct21"/></td>
								 <td class="align-c" colspan="3"><xsl:value-of select="ct22"/></td>
								  <td colspan="2"><xsl:value-of select="ct23_ten"/></td>
								  <td colspan="2"><xsl:value-of select="ct24_ten"/></td>
								 <td colspan="2"><xsl:value-of select="ct25_ten"/></td>
								  <td colspan="2"><xsl:value-of select="ct26_ten"/></td>
								  <td colspan="2"><xsl:value-of select="ct27_ten"/></td>
								  <td colspan="2"><xsl:value-of select="ct28_ten"/></td>
								  <td class="align-c" colspan="2"><xsl:value-of select="ct29"/></td>
								  <td class="align-c" colspan="2"><xsl:value-of select="ct30"/></td>
							  </tr>
							  </xsl:for-each>
						</table>
					   <div><i>(MST: Mã số thuế; CMND: Chứng minh nhân dân)</i></div>
                      			
		</div>	
		</div>		
	<xsl:call-template name="tkhaiFooter"/>
	<table style="page-break-inside: avoid;">
			<tr>
				<td>
					<div id="sigDiv"/>
				</td>
			</tr>
		</table>
	</xsl:template>		
</xsl:stylesheet>