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
	</xsl:template><xsl:template name="tkhaiHeader_QT-LNCL_01">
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
				<tr>
					<td class="align-c">
				  [01] Kỳ tính lợi nhuận sau thuế còn lại sau khi trích lập các quỹ: từ 
				  <xsl:value-of select="$tkchinh/ct01_Tu"/> đến <xsl:value-of select="$tkchinh/ct01_Den"/>
					</td>
				</tr>
				<tr>
					<td class="align-c">
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='C'">
							[02] Lần đầu: [x] [03] Bổ sung lần thứ: [ ]    
                        </xsl:if>
						<xsl:if test="$ttkthue/TKhaiThue/loaiTKhai='B'">
							[02] Lần đầu: [ ] [03] Bổ sung lần thứ: [<xsl:value-of select="$ttkthue/TKhaiThue/soLan"/>]    
                        </xsl:if>
					</td>
				</tr>
				<tr>
					<td>
						<br/>
						
						<table class="ttinnnt_table">
						   <tr>
                    <td colspan="3">
                        <b>[04] Tên người nộp thuế</b>: <xsl:value-of select="$ttkthue/NNT/tenNNT"/>
                    </td>
                </tr>
                <tr>
                    <td colspan="3">
                        <b>[05] Mã số thuế: </b>
                        <xsl:value-of select="$ttkthue/NNT/mst"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[06] </b> Địa chỉ: <xsl:value-of select="$ttkthue/NNT/dchiNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[07]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/NNT/tenHuyenNNT"/>
                    </td>
                    <td colspan="2">
                        <b>[08]</b> Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/NNT/tenTinhNNT"/>
                    </td>
                </tr>
                <tr>
                    <td>
                        <b>[09] </b> Điện thoại: <xsl:value-of select="$ttkthue/NNT/dthoaiNNT"/>
                    </td>
                    <td>
                        <b>[10] </b>Fax: <xsl:value-of select="$ttkthue/NNT/faxNNT"/>
                    </td>
                    <td>
                        <b>[11]</b> E-mail: <xsl:value-of select="$ttkthue/NNT/emailNNT"/>
                    </td>
                </tr>
                <xsl:if test="not($ttkthue/DLyThue)">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[12] Tên đại lý thuế (nếu có): </b>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[13] Mã số thuế: </b>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[14]</b> Địa chỉ: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[15]</b> Quận/Huyện: 
                        </td>
                        <td colspan="2">
                            <b>[16] </b>Tỉnh/Thành phố: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[17]</b> Điện thoại: 
                        </td>
                        <td>
                            <b>[18]</b> Fax: 
                        </td>
                        <td>
                            <b>[19]</b> E-mail: 
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[20] </b> Hợp đồng đại lý thuế: Số  
                        </td>
                        <td colspan="2"> Ngày: 
                        </td>
                    </tr>
                </xsl:if>
                <xsl:if test="$ttkthue/DLyThue">	
                    <tr>
                        <td colspan="3">
                            <br/>
                            <b>[12] Tên đại lý thuế (nếu có): </b>
                            <xsl:value-of select="$ttkthue/DLyThue/tenDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td colspan="3">
                            <b>[13] Mã số thuế: </b>
                            <xsl:value-of select="$ttkthue/DLyThue/mstDLyThue"/>
                        </td>
                    </tr>
                    <tr colspan="3">
                        <td>
                            <b>[14]</b> Địa chỉ: <xsl:value-of select="$ttkthue/DLyThue/dchiDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[15]</b> Quận/Huyện: <xsl:value-of select="$ttkthue/DLyThue/tenHuyenDLyThue"/>
                        </td>
                        <td colspan="2">
                            <b>[16] </b>Tỉnh/Thành phố: <xsl:value-of select="$ttkthue/DLyThue/tenTinhDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[17]</b> Điện thoại: <xsl:value-of select="$ttkthue/DLyThue/dthoaiDLyThue"/>
                        </td>
                        <td>
                            <b>[18]</b> Fax: <xsl:value-of select="$ttkthue/DLyThue/faxDLyThue"/>
                        </td>
                        <td>
                            <b>[19]</b> E-mail: <xsl:value-of select="$ttkthue/DLyThue/emailDLyThue"/>
                        </td>
                    </tr>
                    <tr>
                        <td>
                            <b>[20] </b> Hợp đồng đại lý thuế: Số  <xsl:value-of select="$ttkthue/DLyThue/soHDongDLyThue"/>
                        </td>
                        <td colspan="2"> Ngày: <xsl:value-of select="ihtkk:stringDatetime($ngayKyHDDLyThue,'dd/mm/yyyy')"/>
                        </td>
                    </tr>
		     </xsl:if>
						</table>
					</td>
				</tr>
			</table>
		</div>
	</xsl:template>
 <xsl:template name="tkhaiFooter_01DNHT">
	<xsl:variable name="kskthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue/TKhaiThue"/>
	<br/><span>Tôi cam đoan số liệu khai trên là đúng và chịu trách nhiệm trước pháp luật về những số liệu đã khai./... </span>
	<div class="footer_div">
		<table width="100%">
			<tr>
				<td/>
				<td/>
				<td>                         Ngày <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'dd')"/> tháng <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'mm')"/> năm <xsl:value-of select="ihtkk:stringDatetime($kskthue/ngayKy,'yyyy')"/></td>
			</tr>
			<tr>
				<td width="30%">
				<br/>
					<b>NHÂN VIÊN ĐẠI LÝ THUẾ</b>
				</td>
					<td colspan="1" width="25%">
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>

				<td colspan="1" width="45%" align="center">
				<b>NGƯỜI NỘP THUẾ hoặc  <br/>ĐẠI DIỆN HỢP PHÁP CỦA NGƯỜI NỘP THUẾ</b>
				</td>
			</tr>
			<tr>
				
				<td>
					Họ và tên: <br/>
					Chứng chỉ hành nghề số:
				</td>
				
				<td>
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/tenNVienDLyThue"/>
	
					<xsl:value-of select="$kskthue/DLyThue/NVienDLy/cchiHNghe"/>
				</td>
		
					<td class="align-c">
					
				
					<i> Ký, ghi rõ họ tên, chức vụ và đóng dấu (nếu có)</i>
					</td>
			
				
			</tr>
	
			<tr>
				
				<td/>
				<td/>
				<td class="align-c">
				<br/>
				<br/>					
					<xsl:value-of select="$kskthue/nguoiKy"/>
				</td>
			</tr>
		</table>
		<br/>
		</div>
	</xsl:template>    
  
	<xsl:template match="/">
	    <xsl:variable name="ttkthue" select="HSoThueDTu/HSoKhaiThue/TTinChung/TTinTKhaiThue"/>		
		<xsl:variable name="tkchinh" select="HSoThueDTu/HSoKhaiThue/CTieuTKhaiChinh"/>
		<xsl:variable name="moTaBieuMau" select="'Ban hành kèm theo Thông tư số 61/2016/TT-BTC ngày 11/4/2016 của Bộ Tài chính'"/>
		 <xsl:call-template name="tkhaiHeader_QT-LNCL_01">
		<xsl:with-param name="mauTKhai" select="'01/QT-LNCL'"/>
		<xsl:with-param name="moTaBieuMau" select="$moTaBieuMau"/>
	  </xsl:call-template>

		<div class="ndungtkhai_div">
            <div class="content">
               <div class="align-r"><i>Đơn vị tiền: Đồng Việt Nam</i></div>
				<table class="tkhai_table">
					<tr>
						<td class="align-c"> <b>STT</b></td>
						<td class="align-c"><b>Chỉ tiêu</b></td>
						<td class="align-c"><b>Mã số</b></td>
						<td class="align-c"><b>Số tiền</b></td>
					</tr>
				
					<tr>
						<td class="align-c">1</td>
						<td class="align-c">2</td>
						<td class="align-c">3</td>
						<td class="align-c">4</td>
					</tr>
					<tr>
						  <td class="align-c"><b>1</b></td>
						   <td class="align-l"><b>Lợi nhuận sau thuế TNDN</b></td>
						   <td class="align-c"><b>[21]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct21"/></td>
				</tr>
				<tr>
						  <td class="align-c"><b>2</b></td>
						   <td class="align-l"><b>Các khoản phân phối, trích lập các quỹ theo quy định
được trừ ([22] = [23] + [24] + … + [28])
</b></td>
						   <td class="align-c"><b>[22]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct22"/></td>
				</tr>		
					<tr>
						  <td class="align-c">2.1</td>
						   <td class="align-l">Chia lãi cho các thành viên góp vốn liên kết theo quy định của hợp đồng kinh tế (nếu có)</td>
						   <td class="align-c">[23]</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct23"/></td>
				</tr>		
						<tr>
						  <td class="align-c">2.2</td>
						   <td class="align-l">Bù đắp khoản lỗ của các năm trước đã hết thời hạn được trừ vào lợi nhuận trước thuế</td>
						   <td class="align-c">[24]</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct24"/></td>
				</tr>	
										<tr>
						  <td class="align-c">2.3</td>
						   <td class="align-l">Trích quỹ đặc thù theo quyết định của Thủ tướng Chính phủ (nếu có)</td>
						   <td class="align-c">[25]</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct25"/></td>
				</tr>	
						<tr>
						  <td class="align-c">2.4</td>
						   <td class="align-l">Trích quỹ đầu tư phát triển</td>
						   <td class="align-c">[26]</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct26"/></td>
				</tr>	
			<tr>
						  <td class="align-c">2.5</td>
						   <td class="align-l">Trích quỹ khen thưởng, phúc lợi</td>
						   <td class="align-c">[27]</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct27"/></td>
				</tr>	
					<tr>
						  <td class="align-c">2.6</td>
						   <td class="align-l">Trích quỹ thưởng người quản lý doanh nghiệp, kiểm soát viên</td>
						   <td class="align-c">[28]</td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct28"/></td>
				</tr>	
				<tr>
						  <td class="align-c"><b>3</b></td>
						   <td class="align-l"><b>Lợi nhuận sau thuế còn lại sau khi trích lập các quỹ
phải nộp ngân sách nhà nước ([29] = [21] - [22])
</b></td>
						   <td class="align-c"><b>[29]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct29"/></td>
				</tr>
					<tr>
						  <td class="align-c"><b>4</b></td>
						   <td class="align-l"><b>Lợi nhuận sau thuế còn lại sau khi trích lập các quỹ đã tạm nộp trong năm
</b></td>
						   <td class="align-c"><b>[30]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct30"/></td>
				</tr>	
									<tr>
						  <td class="align-c"><b>5</b></td>
						   <td class="align-l"><b>Lợi nhuận sau thuế còn lại sau khi trích lập các quỹ
còn phải nộp ngân sách nhà nước ([31] = [29] - [30])

</b></td>
						   <td class="align-c"><b>[31]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct31"/></td>
				</tr>
						<tr>
						  <td class="align-c"><b>6</b></td>
						   <td class="align-l"><b>20% số lợi nhuận sau thuế còn lại sau khi trích lập các quỹ phải nộp ngân sách nhà nước ([32] = [29]*20%)</b></td>
						   <td class="align-c"><b>[32]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct32"/></td>
				</tr>	
								<tr>
						  <td class="align-c"><b>7</b></td>
						   <td class="align-l"><b>Chênh lệch giữa số lợi nhuận sau thuế còn lại sau khi trích lập các quỹ còn phải nộp ngân sách nhà nước với
20% số lợi nhuận sau thuế còn lại sau khi trích lập các quỹ phải nộp ngân sách nhà nước ([33] = [31] - [32])</b></td>
						   <td class="align-c"><b>[33]</b></td>
						   <td class="number align-r"><xsl:value-of select="$tkchinh/ct33"/></td>
				</tr>		
				
		</table>
		<div>    <b>8. Tiền chậm nộp của khoản chênh lệch từ 20% trở lên đến ngày hết hạn nộp lợi nhuận sau thuế còn lại sau khi trích lập các quỹ theo quyết toán (trường hợp nộp lợi nhuận sau thuế còn lại sau khi trích lập các quỹ theo quyết toán trước thời hạn thì tính đến ngày nộp lợi nhuận sau thuế còn lại sau khi trích lập các quỹ)</b></div>
		<div>    [M1] Số ngày chậm nộp <xsl:value-of select="$tkchinh/soNgayChamNop"/> ngày, từ ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/tuNgay,'dd/mm/yyyy')"/> đến ngày <xsl:value-of select="ihtkk:stringDatetime($tkchinh/denNgay,'dd/mm/yyyy')"/> </div>
	<div>    [M2] Số tiền chậm nộp: <xsl:value-of select="$tkchinh/soTienChamNop"/></div>
					
<table style="page-break-inside: avoid;">
<tr>
<td>	   
	 <xsl:call-template name="tkhaiFooter_01DNHT"/>
	<br/>
<div id="sigDiv"/>
</td>
</tr>
</table>	
	</div>
		</div>
		
		
	</xsl:template>		
</xsl:stylesheet>