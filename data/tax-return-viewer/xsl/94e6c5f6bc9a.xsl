<?xml version="1.0" encoding="UTF-8"?>
<xsl:stylesheet version="1.0" xmlns:xsl="http://www.w3.org/1999/XSL/Transform" xmlns:ihtkk="http://www.nhantokhai.gdt.gov.vn/xslt" xmlns:xsi="http://www.w3.org/2001/XMLSchema-instance" xmlns:msxsl="urn:schemas-microsoft-com:xslt" exclude-result-prefixes="xsl xsi ihtkk ixc exsl" xmlns:exsl="http://exslt.org/common" xmlns:ixc="urn:itax-web:compat">
<xsl:output method="html" encoding="UTF-8" omit-xml-declaration="yes" indent="yes"/><xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/><xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/><xsl:variable name="ttchungtb" select="TBaoThue/TTinChung"/><xsl:variable name="ttchungdk" select="DKyThue/TTinChung"/><xsl:param name="ngayKyHDDLyThue" select="$ttkthue/DLyThue/ngayKyHDDLyThue"/><xsl:param name="kyKKhai" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhai"/><xsl:param name="kieuKy" select="$ttkthue/TKhaiThue/KyKKhaiThue/kieuKy"/><xsl:param name="tuNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay"/><xsl:param name="denNgay" select="$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay"/><xsl:param name="smallcase" select="'abcdefghijklmnopqrstuvwxyzàèìòùáéíóúýâêîôûãñõäëïöüÿåæœçđøặằắậầấụờớợựừứệềếọộồốịỳủơổ'"/><xsl:param name="uppercase" select="'ABCDEFGHIJKLMNOPQRSTUVWXYZÀÈÌÒÙÁÉÍÓÚÝÂÊÎÔÛÃÑÕÄËÏÖÜŸÅÆŒÇÐØẶẰẮẬẦẤỤỜỚỢỰỪỨỆỀẾỌỘỒỐỊỲỦƠỔ'"/><xsl:template name="BieuNguDatNuoc05TNDN">
		<xsl:param name="mauTKhai_"/>
		<xsl:param name="moTaBieuMau_"/>
		<xsl:param name="ttkthue_"/>
		<xsl:param name="ghuchuTK_"/>
		<tr>
			<td style="width:75%;text-align:center">
				<b/>
				<br/>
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
	
	</xsl:template><xsl:template name="tkhaiHeader-05TNDN">
		<xsl:param name="mauTKhai"/>
		<xsl:param name="moTaBieuMau"/>
		<xsl:param name="ghuchuTK"/>
		<div class="header_div">
			<table>
				<xsl:call-template name="BieuNguDatNuoc05TNDN">
					<xsl:with-param name="mauTKhai_" select="$mauTKhai"/>
					<xsl:with-param name="moTaBieuMau_" select="$moTaBieuMau"/>
					<xsl:with-param name="ttkthue_" select="$ttkthue"/>
					<xsl:with-param name="ghuchuTK_" select="$ghuchuTK"/>
				</xsl:call-template>
				</table>
				<table>
				<tr>
                    <td class="align-c"><b>CỘNG HOÀ XÃ HỘI CHỦ NGHĨA VIỆT NAM</b></td>	
                </tr>
                <tr>
                    <td class="align-c"><b><u>Độc lập - Tự do - Hạnh phúc</u></b></td>	
                </tr>
                <tr>
                    <td class="align-c"><b><u/></b></td>	
                </tr>
                <tr>
                    <td class="align-c"><br/><b>TỜ KHAI THUẾ THU NHẬP DOANH NGHIỆP</b></td>	
                </tr>
                <tr>
                    <td class="align-c"><b>ĐỐI VỚI THU NHẬP TỪ CHUYỂN NHƯỢNG VỐN</b></td>	
                </tr>
                <tr>
                    <td class="align-c"><i>(của tổ chức nước ngoài kinh doanh tại Việt Nam hoặc có thu nhập tại Việt Nam </i></td>	
                </tr>
                <tr>
                    <td class="align-c"><i>không hoạt động theo Luật Đầu tư, Luật Doanh nghiệp)</i></td>	
                </tr>
                <tr>
					<td class="align-c">
						<b>[01]</b> Kỳ tính thuế: <xsl:value-of select="ihtkk:kyTinhThue($kyKKhai,$kieuKy,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiTuNgay,$ttkthue/TKhaiThue/KyKKhaiThue/kyKKhaiDenNgay)"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							<b>[02]</b> Lần đầu: [X] <b>[03] </b>Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							<b>[02]</b> Lần đầu: [ ] <b>[03] </b>Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr/>
				<tr>
					<td>
						<br/>
						<table class="ttinnnt_table">
							<tr>
								<td colspan="3"><b>Bên chuyển nhượng vốn:</b></td>
							<tr/>
							</tr>
							<tr>
								<td colspan="3">[04] Tên tổ chức có vốn chuyển nhượng: <xsl:value-of select="$tkchinh/BenCNVon/ct04"/></td>
							</tr>
							<tr>
								<td colspan="3">[05] Địa chỉ trụ sở chính: <xsl:value-of select="$tkchinh/BenCNVon/ct05"/></td>
							</tr>
							<tr>
								<td colspan="3"><b>Bên nhận chuyển nhượng vốn:</b></td>
							<tr/>
							</tr>
							<tr>
								<td colspan="3">[06] Tên tổ chức hoặc cá nhân nhận vốn chuyển nhượng: <xsl:value-of select="$tkchinh/BenNhanCNVon/ct06"/></td>
							</tr>
							<tr>
								<td colspan="3">[07] Quốc tịch: <xsl:value-of select="$tkchinh/BenNhanCNVon/ct07"/></td>
							</tr>
							<tr>
								<td colspan="3">[08] Địa chỉ trụ sở chính: <xsl:value-of select="$tkchinh/BenNhanCNVon/ct08"/></td>
							</tr>
                            <tr>
								<td colspan="3">[09] Mã số thuế (đối với doanh nghiệp) hoặc số chứng minh nhân dân, số hộ chiếu  (đối với cá nhân): <xsl:value-of select="$tkchinh/BenNhanCNVon/ct09"/></td>
							</tr>
							<xsl:if test="$ttkthue/DLyThue">
								<tr>
									<td colspan="3">
										<b>[10] Tên đại lý thuế (nếu có): </b>
										<xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
									</td>
								</tr>
								<tr>
									<td colspan="3">[11] Mã số thuế: <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/></td>
								</tr>
								<tr colspan="3">
									<td>[12] Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/></td>
								</tr>
								<tr>
									<td>[13] Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/></td>
									<td colspan="2">[14] Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/></td>
								</tr>
								<tr>
									<td>[15] Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/></td>
									<td>[16] Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/></td>
									<td>[17] E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/></td>
								</tr>
								<tr>
									<td>[18] Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/></td>
									<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/></td>
								</tr>
							</xsl:if>
							<xsl:if test="not($ttkthue/DLyThue)">
								<tr>
									<td colspan="3">
									<b>[10] Tên đại lý thuế (nếu có): </b>
									</td>
								</tr>
								<tr>
									<td colspan="3">[11] Mã số thuế: </td>
								</tr>
								<tr colspan="3">
									<td>[12] Địa chỉ: </td>
								</tr>
								<tr>
									<td>[13] Quận/Huyện: </td>
									<td colspan="2">[14] Tỉnh/Thành phố: </td>
								</tr>
								<tr>
									<td>[15] Điện thoại: </td>
									<td>[16] Fax:</td>
									<td>[17] E-mail:</td>
								</tr>
								<tr>
									<td>[18] Hợp đồng đại lý thuế: Số  </td>
									<td colspan="2"> Ngày:</td>
								</tr>
							</xsl:if>
                            <tr>
								<td colspan="3"><b>[19] Tên doanh nghiệp có vốn được chuyển nhượng: </b> <xsl:value-of select="$tkchinh/DNCoVonDuocCN/ct19"/></td>
							<tr/>
							</tr>
							<tr>
								<td colspan="3">[20] Mã số thuế: <xsl:value-of select="$tkchinh/DNCoVonDuocCN/ct20"/></td>
							</tr>
							<tr>
									<td>[21] Hợp đồng chuyển nhượng: số  <xsl:value-of select="$tkchinh/DNCoVonDuocCN/ct21_so"/>
									</td>
									<td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($tkchinh/DNCoVonDuocCN/ct21_ngay,'dd/mm/yyyy')"/>
									</td>
						    </tr>
						</table>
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
	<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
	<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 156/2013/TT-BTC  ngày 6/11/2013 của  Bộ Tài chính'"/>
	<xsl:variable name="ghiChuPL" select="''"/>
		 <xsl:call-template name="tkhaiHeader-05TNDN">
		<xsl:with-param name="mauTKhai" select="'05/TNDN'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
		<xsl:with-param name="ghuchuTK" select="''"/>
	  </xsl:call-template>
		<div class="ndungtkhai_div">
		 <div class="content">
			   <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
					<table class="tkhai_table">
						 <tr>
						   <td class="align-c"><b>STT</b></td>
						   <td class="align-c"><b>Chỉ tiêu</b></td>
						   <td class="align-c"><b>Mã chỉ tiêu</b></td>
						   <td class="align-c"><b>Giá trị</b></td>
						 </tr>
						 <tr>
						   <td class="align-c">(1)</td>
						   <td class="align-c">(2)</td>
						   <td class="align-c">(3)</td>
						   <td class="align-c">(4)</td>
						 </tr>
					     <tr>
						   <td class="align-c">1</td>
						   <td class="align-l">Giá chuyển nhượng</td>
						   <td class="align-c">[22]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct22)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">2</td>
						   <td class="align-l">Giá mua của phần vốn chuyển nhượng</td>
						   <td class="align-c">[23]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct23)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">3</td>
						   <td class="align-l">Chi phí chuyển nhượng</td>
						   <td class="align-c">[24]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct24)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">4</td>
						   <td class="align-l">Thu nhập từ hoạt động chuyển nhượng vốn [25]=[22]-[23]-[24]</td>
						   <td class="align-c">[25]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct25)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">5</td>
						   <td class="align-l">Thuế suất (%)</td>
						   <td class="align-c">[26]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct26)"/></td>
						 </tr>  
						 <tr>
						   <td class="align-c">6</td>
						   <td class="align-l">Số thuế thu nhập doanh nghiệp (TNDN) phải nộp [27]=[25]x[26]</td>
						   <td class="align-c">[27]</td>
						   <td class="align-r"><xsl:value-of select="ihtkk:formatNumber($tkchinh/ct27)"/></td>
						 </tr>  
						 
					 </table>
		 </div>		
      </div>	
<table style="page-break-inside: avoid;width:100%">
<tr>
<td>		  
   <div class="ghichu">   
		<xsl:call-template name="tkhaiFooter"/>
	</div>
<div id="sigDiv"/>
</td>
</tr>
</table>	
      	</xsl:template>		
</xsl:stylesheet>